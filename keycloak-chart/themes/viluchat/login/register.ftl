<#import "layout.ftl" as layout>

<#macro field name label value="" type="text" autocomplete="off">
  <label for="${name}">${label}</label>
  <#if type == "password">
    <div class="password">
      <input id="${name}" name="${name}" type="password" autocomplete="${autocomplete}" required <#if messagesPerField.existsError(name)>aria-invalid="true"</#if>>
      <@layout.passwordToggle name />
    </div>
  <#else>
    <input id="${name}" name="${name}" type="${type}" value="${value}" autocomplete="${autocomplete}" required <#if messagesPerField.existsError(name)>aria-invalid="true"</#if>>
  </#if>
  <#if messagesPerField.existsError(name)>
    <p class="field-error">${kcSanitize(messagesPerField.get(name))?no_esc}</p>
  </#if>
</#macro>

<@layout.page msg("registerTitle")>
  <h1>${msg("registerTitle")}</h1>
  <p class="muted">${msg("registerSubtitle")}</p>

  <#if message?has_content && !messagesPerField.existsError("firstName", "lastName", "email", "username", "password", "password-confirm")>
    <p class="alert ${message.type}" role="alert">${kcSanitize(message.summary)?no_esc}</p>
  </#if>

  <form action="${url.registrationAction}" method="post">
    <@field name="firstName" label=msg("firstName") value=(register.formData.firstName!'') autocomplete="given-name" />
    <@field name="lastName" label=msg("lastName") value=(register.formData.lastName!'') autocomplete="family-name" />
    <@field name="email" label=msg("email") value=(register.formData.email!'') type="email" autocomplete="email" />
    <#if !realm.registrationEmailAsUsername>
      <@field name="username" label=msg("username") value=(register.formData.username!'') autocomplete="username" />
    </#if>
    <#if passwordRequired??>
      <@field name="password" label=msg("password") type="password" autocomplete="new-password" />
      <@field name="password-confirm" label=msg("passwordConfirm") type="password" autocomplete="new-password" />
    </#if>
    <#if recaptchaRequired??>
      <script src="https://www.google.com/recaptcha/api.js" async defer></script>
      <div class="g-recaptcha" data-size="compact" data-sitekey="${recaptchaSiteKey}"></div>
    </#if>
    <button class="submit" type="submit">${msg("doRegister")}</button>
  </form>

  <p class="register"><a href="${url.loginUrl}">${msg("backToSignIn")}</a></p>
</@layout.page>
