// Fill these in from your Supabase project (Project Settings → API).
// The anon key is meant to be public: the database rules in supabase-setup.sql
// only let the signed-in shared account read or change anything.
window.SPEND_CONFIG = {
  url: "",            // e.g. "https://abcdxyz.supabase.co"
  anonKey: "",        // the "anon public" key
  sharedEmail: "",    // the one login you create for both of you, e.g. "ourlog@yourdomain.com"
  passwordPrefix: "ourlog-" // the account's password is this + your 4-digit code, e.g. ourlog-1234
};
