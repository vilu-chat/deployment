<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="robots" content="noindex, nofollow">
  <title>${msg("signInTitle")} · ViLuChat</title>
  <link rel="icon" type="image/svg+xml" href="${url.resourcesPath}/img/logo.svg">
  <link rel="stylesheet" href="${url.resourcesPath}/css/login.css">
  <script src="${url.resourcesPath}/js/password-toggle.js" defer></script>
</head>
<body>
  <aside class="brand">
    <img src="${url.resourcesPath}/img/logo.svg" alt="" width="96" height="96">
    <span>ViLuChat</span>
  </aside>

  <main>
    <div class="card">
      <h1>${msg("signInTitle")}</h1>
      <p class="muted">${msg("signInSubtitle")}</p>

      <#assign hasCredentialError = messagesPerField.existsError("username", "password")>
      <#if hasCredentialError>
        <p class="alert error" role="alert">${kcSanitize(messagesPerField.getFirstError("username", "password"))?no_esc}</p>
      <#elseif message?has_content && (message.type != "warning" || !isAppInitiatedAction??)>
        <p class="alert ${message.type}" role="alert">${kcSanitize(message.summary)?no_esc}</p>
      </#if>

      <form action="${url.loginAction}" method="post">
        <#if !usernameHidden??>
          <label for="username"><#if !realm.loginWithEmailAllowed>${msg("username")}<#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}<#else>${msg("email")}</#if></label>
          <input id="username" name="username" type="text" value="${(login.username!'')}" placeholder="${msg("usernamePlaceholder")}" autocomplete="username" autocapitalize="none" required autofocus <#if hasCredentialError>aria-invalid="true"</#if>>
        </#if>

        <label for="password">${msg("password")}</label>
        <div class="password">
          <input id="password" name="password" type="password" placeholder="${msg("passwordPlaceholder")}" autocomplete="current-password" required <#if hasCredentialError>aria-invalid="true"</#if>>
          <button type="button" id="password-toggle" aria-label="Show password" aria-pressed="false">
            <svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true">
              <path d="M2 12s3.500-7 10-7 10 7 10 7-3.500 7-10 7-10-7-10-7Z"/>
              <circle cx="12" cy="12" r="3"/>
            </svg>
          </button>
        </div>

        <#if realm.rememberMe && !usernameHidden??>
          <label class="remember">
            <input name="rememberMe" type="checkbox" <#if login.rememberMe??>checked</#if>>
            ${msg("rememberMe")}
          </label>
        </#if>

        <input type="hidden" name="credentialId" value="<#if auth.selectedCredential?has_content>${auth.selectedCredential}</#if>">
        <button class="submit" name="login" type="submit">${msg("doLogIn")}</button>
      </form>

      <#if realm.password && realm.registrationAllowed && !registrationDisabled??>
        <p class="register muted">${msg("noAccount")} <a href="${url.registrationUrl}">${msg("doRegister")}</a></p>
      </#if>
    </div>
  </main>
</body>
</html>
