(function () {
  const configured = window.SUPABASE_URL &&
    window.SUPABASE_ANON_KEY &&
    !window.SUPABASE_URL.includes("COLE_AQUI") &&
    !window.SUPABASE_ANON_KEY.includes("COLE_AQUI");

  if (!configured || !window.supabase) {
    alert("Configure a URL e a chave pública do Supabase em supabase-config.js antes de entrar no painel.");
    window.location.href = "index.html";
    return;
  }

  window.supabaseClient = window.supabase.createClient(
    window.SUPABASE_URL,
    window.SUPABASE_ANON_KEY
  );

  window.addEventListener("DOMContentLoaded", async () => {
    const { data, error } = await window.supabaseClient.auth.getSession();
    if (error || !data.session) {
      window.location.href = "index.html";
      return;
    }

    const user = data.session.user;
    const displayName =
      user.user_metadata?.display_name ||
      user.email?.split("@")[0] ||
      "Usuário";

    const greeting = document.getElementById("userGreeting");
    const avatar = document.getElementById("avatarLetter");
    const title = document.getElementById("pageTitle");
    if (greeting) greeting.textContent = displayName;
    if (avatar) avatar.textContent = displayName.trim().charAt(0).toUpperCase();
    if (title) title.textContent = `Olá, ${displayName} 👋`;

    // Busca o perfil e disponibiliza o papel para a interface.
    const { data: profile } = await window.supabaseClient
      .from("finance_profiles")
      .select("role, display_name")
      .eq("id", user.id)
      .maybeSingle();

    window.currentFinanceUser = {
      id: user.id,
      email: user.email,
      displayName: profile?.display_name || displayName,
      role: profile?.role || "user"
    };
  });
})();
