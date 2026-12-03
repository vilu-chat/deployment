<#import "layout.ftl" as layout>
<@layout.page msg("signInTitle")>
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
          <@layout.passwordToggle "password" />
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
</@layout.page>
