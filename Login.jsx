import { useState } from 'react';

// ──────────────────────────────────────────────────────────────────────────────
// CONFIG — Altere aqui quando o número do bot estiver definido
// ──────────────────────────────────────────────────────────────────────────────
const WHATSAPP_NUMBER = '5585999999999'; // 55 = Brasil | 85 = Fortaleza | restante = bot
const WHATSAPP_MENSAGEM_INICIAL = 'Olá! Acabei de fazer login no Assistente Virtual Unifor.';

// Logo UNIFOR embutido em base64 (JPEG, ~11KB)
const LOGO_UNIFOR = 'data:image/jpeg;base64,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';

// ──────────────────────────────────────────────────────────────────────────────
// CSS injetado no próprio componente
// ──────────────────────────────────────────────────────────────────────────────
const styles = `
  .login-container *,
  .login-container *::before,
  .login-container *::after { box-sizing: border-box; }

  .login-container {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #F5F7FB;
    padding: 20px;
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto,
      'Helvetica Neue', Arial, sans-serif;
    color: #1A1A2E;
  }

  .login-card {
    width: 100%;
    max-width: 440px;
    background: #FFFFFF;
    border-radius: 16px;
    padding: 40px 32px;
    box-shadow: 0 4px 24px rgba(0, 0, 0, 0.06);
    border: 1px solid #EDF1F7;
  }

  .login-logo {
    display: flex;
    justify-content: center;
    margin-bottom: 16px;
  }

  .login-logo img {
    width: 56px;
    height: auto;
    display: block;
  }

  .login-title {
    text-align: center;
    font-size: 22px;
    font-weight: 700;
    color: #1A1A2E;
    margin: 0 0 8px;
  }

  .login-subtitle {
    text-align: center;
    font-size: 14px;
    color: #6B7280;
    margin: 0 0 28px;
  }

  .login-form { display: flex; flex-direction: column; gap: 18px; }

  .form-field { display: flex; flex-direction: column; gap: 6px; }

  .form-field label {
    font-size: 14px;
    font-weight: 600;
    color: #1A1A2E;
  }

  .form-field input {
    width: 100%;
    height: 44px;
    padding: 0 14px;
    font-size: 14px;
    border: 1px solid #E5E7EB;
    border-radius: 10px;
    outline: none;
    background: #FFFFFF;
    color: #1A1A2E;
    transition: border-color 0.15s ease, box-shadow 0.15s ease;
    font-family: inherit;
  }

  .form-field input::placeholder { color: #9CA3AF; }

  .form-field input:focus {
    border-color: #1F3AF2;
    box-shadow: 0 0 0 3px rgba(31, 58, 242, 0.12);
  }

  .form-field input:disabled {
    background: #F9FAFB;
    cursor: not-allowed;
  }

  .input-password-wrapper { position: relative; }
  .input-password-wrapper input { padding-right: 44px; }

  .btn-toggle-password {
    position: absolute;
    right: 8px;
    top: 50%;
    transform: translateY(-50%);
    background: transparent;
    border: none;
    color: #1F3AF2;
    cursor: pointer;
    padding: 6px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 6px;
  }

  .btn-toggle-password:hover { background: rgba(31, 58, 242, 0.08); }

  .form-options {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: -4px;
    flex-wrap: wrap;
    gap: 8px;
  }

  .checkbox-label {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    font-size: 14px;
    color: #374151;
    cursor: pointer;
    user-select: none;
  }

  .checkbox-label input[type='checkbox'] {
    width: 16px;
    height: 16px;
    accent-color: #1F3AF2;
    cursor: pointer;
  }

  .link-forgot {
    font-size: 14px;
    font-weight: 600;
    color: #1F3AF2;
    text-decoration: none;
  }

  .link-forgot:hover { text-decoration: underline; }

  .form-error {
    margin: 0;
    padding: 10px 12px;
    background: #FEF2F2;
    color: #B91C1C;
    border: 1px solid #FECACA;
    border-radius: 8px;
    font-size: 13px;
  }

  .btn-submit {
    height: 48px;
    background: #1F3AF2;
    color: #FFFFFF;
    font-size: 15px;
    font-weight: 600;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    margin-top: 8px;
    transition: background 0.15s ease, transform 0.05s ease;
    font-family: inherit;
  }

  .btn-submit:hover:not(:disabled) { background: #1A30D0; }
  .btn-submit:active:not(:disabled) { transform: translateY(1px); }
  .btn-submit:disabled { opacity: 0.7; cursor: not-allowed; }
`;

export default function Login() {
  const [matricula, setMatricula] = useState('');
  const [senha, setSenha] = useState('');
  const [mostrarSenha, setMostrarSenha] = useState(false);
  const [continuarConectado, setContinuarConectado] = useState(false);
  const [erro, setErro] = useState('');
  const [carregando, setCarregando] = useState(false);

  const handleSubmit = async (e) => {
    e.preventDefault();
    setErro('');

    if (!matricula.trim()) {
      setErro('Informe sua matrícula.');
      return;
    }
    if (!senha) {
      setErro('Informe sua senha.');
      return;
    }

    setCarregando(true);

    // ─── TODO: INTEGRAÇÃO COM A API ───────────────────────────────────────────
    // Quando o endpoint /auth/login estiver pronto:
    //
    // try {
    //   const res = await fetch('http://localhost:8000/auth/login', {
    //     method: 'POST',
    //     headers: { 'Content-Type': 'application/json' },
    //     body: JSON.stringify({ matricula, senha }),
    //   });
    //   if (!res.ok) throw new Error('Matrícula ou senha incorretos.');
    //   const { access_token } = await res.json();
    //   const storage = continuarConectado ? localStorage : sessionStorage;
    //   storage.setItem('access_token', access_token);
    //   redirecionarWhatsApp();
    // } catch (err) {
    //   setErro(err.message);
    //   setCarregando(false);
    // }
    // ──────────────────────────────────────────────────────────────────────────

    // Mock enquanto não há API: simula latência e redireciona
    await new Promise((r) => setTimeout(r, 600));
    redirecionarWhatsApp();
  };

  const redirecionarWhatsApp = () => {
    const texto = encodeURIComponent(WHATSAPP_MENSAGEM_INICIAL);
    window.location.href = `https://wa.me/${WHATSAPP_NUMBER}?text=${texto}`;
  };

  return (
    <div className="login-container">
      <style>{styles}</style>

      <div className="login-card">
        <div className="login-logo">
          <img src={LOGO_UNIFOR} alt="UNIFOR" />
        </div>

        <h1 className="login-title">Acesse sua conta Unifor</h1>
        <p className="login-subtitle">
          Entre e utilize nossos serviços digitais em um só lugar
        </p>

        <form onSubmit={handleSubmit} className="login-form" noValidate>
          <div className="form-field">
            <label htmlFor="matricula">Matrícula</label>
            <input
              id="matricula"
              type="text"
              placeholder="Matrícula"
              value={matricula}
              onChange={(e) => setMatricula(e.target.value)}
              autoComplete="username"
              disabled={carregando}
            />
          </div>

          <div className="form-field">
            <label htmlFor="senha">Senha</label>
            <div className="input-password-wrapper">
              <input
                id="senha"
                type={mostrarSenha ? 'text' : 'password'}
                placeholder="Senha"
                value={senha}
                onChange={(e) => setSenha(e.target.value)}
                autoComplete="current-password"
                disabled={carregando}
              />
              <button
                type="button"
                className="btn-toggle-password"
                onClick={() => setMostrarSenha((v) => !v)}
                aria-label={mostrarSenha ? 'Ocultar senha' : 'Mostrar senha'}
                tabIndex={-1}
              >
                {mostrarSenha ? <IconOlhoFechado /> : <IconOlho />}
              </button>
            </div>
          </div>

          <div className="form-options">
            <label className="checkbox-label">
              <input
                type="checkbox"
                checked={continuarConectado}
                onChange={(e) => setContinuarConectado(e.target.checked)}
                disabled={carregando}
              />
              <span>Continuar conectado</span>
            </label>
            <a
              href="#"
              className="link-forgot"
              onClick={(e) => {
                e.preventDefault();
                alert('Fluxo de recuperação de senha ainda não implementado.');
              }}
            >
              Esqueci minha senha
            </a>
          </div>

          {erro && <p className="form-error">{erro}</p>}

          <button type="submit" className="btn-submit" disabled={carregando}>
            {carregando ? 'Entrando…' : 'Acessar'}
          </button>
        </form>
      </div>
    </div>
  );
}

function IconOlho() {
  return (
    <svg
      width="20"
      height="20"
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="2"
      strokeLinecap="round"
      strokeLinejoin="round"
    >
      <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8S1 12 1 12z" />
      <circle cx="12" cy="12" r="3" />
    </svg>
  );
}

function IconOlhoFechado() {
  return (
    <svg
      width="20"
      height="20"
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="2"
      strokeLinecap="round"
      strokeLinejoin="round"
    >
      <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24" />
      <line x1="1" y1="1" x2="23" y2="23" />
    </svg>
  );
}
