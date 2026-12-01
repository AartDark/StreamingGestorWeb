import { useMemo, useState } from 'react';
import { Activity, Bell, ChevronDown, Clapperboard, CreditCard, Film, LayoutDashboard, Menu, Plus, Search, Settings, ShieldCheck, Users, X } from 'lucide-react';

const initialClients = [
  { id: 'CL-1048', name: 'Laura M�ndez', email: 'laura.mendez@email.com', initials: 'LM', plan: 'Premium', status: 'Activo', renewal: '12 dic 2026' },
  { id: 'CL-1047', name: 'Andr�s Rojas', email: 'andres.rojas@email.com', initials: 'AR', plan: 'Est�ndar', status: 'Activo', renewal: '14 dic 2026' },
  { id: 'CL-1046', name: 'Valentina Cruz', email: 'valentina.cruz@email.com', initials: 'VC', plan: 'Familiar', status: 'Por renovar', renewal: '16 dic 2026' },
  { id: 'CL-1045', name: 'Mateo Torres', email: 'mateo.torres@email.com', initials: 'MT', plan: 'Premium', status: 'Activo', renewal: '18 dic 2026' },
  { id: 'CL-1044', name: 'Sof�a Herrera', email: 'sofia.herrera@email.com', initials: 'SH', plan: 'Est�ndar', status: 'Vencido', renewal: '27 nov 2026' },
];
const services = [
  { name: 'Netflix', category: 'Pel�culas y series', mark: 'N', color: '#e50914', plans: 3 },
  { name: 'Disney+', category: 'Familia y entretenimiento', mark: 'D+', color: '#1769ff', plans: 2 },
  { name: 'Spotify', category: 'M�sica y p�dcast', mark: 'S', color: '#1db954', plans: 3 },
  { name: 'Prime Video', category: 'Pel�culas y series', mark: 'P', color: '#00a8e1', plans: 2 },
];
const navItems = [
  { id: 'overview', label: 'Resumen', icon: LayoutDashboard },
  { id: 'clients', label: 'Clientes', icon: Users },
  { id: 'subscriptions', label: 'Suscripciones', icon: CreditCard },
  { id: 'services', label: 'Servicios', icon: Clapperboard },
];
const initialSubscriptions = [
  { client: 'Laura M�ndez', service: 'Netflix', plan: 'Premium', amount: '$ 32.900', date: '12 dic 2026', status: 'Activa' },
  { client: 'Andr�s Rojas', service: 'Spotify', plan: 'Individual', amount: '$ 16.900', date: '14 dic 2026', status: 'Activa' },
  { client: 'Valentina Cruz', service: 'Disney+', plan: 'Familiar', amount: '$ 28.900', date: '16 dic 2026', status: 'Por renovar' },
  { client: 'Mateo Torres', service: 'Prime Video', plan: 'Mensual', amount: '$ 24.900', date: '18 dic 2026', status: 'Activa' },
];

// Componentes compartidos para conservar estilos y estados visuales consistentes.
function Avatar({ initials, small = false }) { return <span className={`avatar ${small ? 'avatar-sm' : ''}`}>{initials}</span>; }
function Badge({ children }) {
  const color = children === 'Activo' || children === 'Activa' ? 'green' : children === 'Vencido' ? 'red' : 'amber';
  return <span className={`badge badge-${color}`}><i />{children}</span>;
}
function ServiceMark({ name }) {
  const service = services.find((item) => item.name === name) || { mark: '?', color: '#7062ed' };
  return <span className="service-mark" style={{ '--mark-color': service.color }}>{service.mark}</span>;
}
function MoreDots() { return <span className="more-dots"></span>; }

export default function App() {
  const [active, setActive] = useState('overview');
  const [clients] = useState(initialClients);
  const [subscriptions, setSubscriptions] = useState(initialSubscriptions);
  const [query, setQuery] = useState('');
  const [showForm, setShowForm] = useState(false);
  const [mobileNav, setMobileNav] = useState(false);
  const [notice, setNotice] = useState('');
  const visibleClients = useMemo(() => clients.filter((client) => `${client.name} ${client.email} ${client.id}`.toLowerCase().includes(query.toLowerCase())), [clients, query]);
  const pageTitle = navItems.find((item) => item.id === active)?.label || 'Resumen';

  function addSubscription(event) {
    event.preventDefault();
    const data = new FormData(event.currentTarget);
    const amount = Number(data.get('amount')).toLocaleString('es-CO');
    setSubscriptions((current) => [{ client: data.get('client'), service: data.get('service'), plan: data.get('plan'), amount: `$ ${amount}`, date: '12 ene 2027', status: 'Activa' }, ...current]);
    setShowForm(false);
    setNotice('Suscripci�n agregada a la vista de demostraci�n.');
    window.setTimeout(() => setNotice(''), 3000);
  }

  return <div className="app-shell">
    <aside className={`sidebar ${mobileNav ? 'sidebar-open' : ''}`}>
      <div className="brand"><span className="brand-icon"><Film size={19} /></span><span>streaming<span className="brand-light">gestor</span></span><button className="icon-button sidebar-close" onClick={() => setMobileNav(false)} aria-label="Cerrar men�"><X size={18} /></button></div>
      <div className="workspace"><span className="minor-label">ESPACIO DE TRABAJO</span><button className="workspace-select"><i />Mi negocio <ChevronDown size={15} /></button></div>
      <nav className="main-nav" aria-label="Navegaci�n principal"><span className="minor-label">MEN� PRINCIPAL</span>
        {navItems.map(({ id, label, icon: Icon }) => <button key={id} className={`nav-item ${active === id ? 'nav-active' : ''}`} onClick={() => { setActive(id); setMobileNav(false); }}><Icon size={18} /><span>{label}</span>{id === 'clients' && <small>1.248</small>}</button>)}
        <span className="minor-label nav-subtitle">PREFERENCIAS</span><button className="nav-item" onClick={() => setNotice('Configuraci�n disponible en el m�dulo del servidor.')}><Settings size={18} /><span>Configuraci�n</span></button>
      </nav>
      <div className="sidebar-bottom"><div className="help-card"><strong>�Necesitas ayuda?</strong><p>Consulta la gu�a r�pida de StreamingGestor.</p><button onClick={() => setNotice('Selecciona un m�dulo del men� para comenzar.')}>Ver gu�a ?</button></div><div className="user-card"><Avatar initials="CR" /><span><strong>Carlos Ramirez</strong><small>Administrador</small></span><MoreDots /></div></div>
    </aside>
    {mobileNav && <button className="nav-scrim" onClick={() => setMobileNav(false)} aria-label="Cerrar men�" />}
    <main className="main-area">
      <header className="topbar"><button className="icon-button mobile-menu" onClick={() => setMobileNav(true)} aria-label="Abrir men�"><Menu size={20} /></button><div className="breadcrumb">Panel de gesti�n <span>/</span> <strong>{pageTitle}</strong></div><div className="top-actions"><label className="search-box"><Search size={16} /><input value={query} onChange={(event) => setQuery(event.target.value)} placeholder="Buscar clientes..." aria-label="Buscar clientes" /></label><button className="icon-button notification" onClick={() => setNotice('No tienes notificaciones nuevas.')} aria-label="Notificaciones"><Bell size={18} /></button><span className="top-divider" /><button className="profile-button"><Avatar initials="CR" small /><span>Carlos Ramirez</span><ChevronDown size={15} /></button></div></header>
      <div className="page-content">
        <section className="page-heading"><div><span className="eyebrow">STREAMINGGESTOR / ADMINISTRACI�N</span><h1>{active === 'overview' ? 'Buenos d�as, Carlos ??' : pageTitle}</h1><p>{active === 'overview' ? 'Este es el resumen de tu operaci�n para hoy.' : `Administra y consulta la informaci�n de ${pageTitle.toLowerCase()}.`}</p></div><button className="primary-button" onClick={() => setShowForm(true)}><Plus size={17} /> Nueva suscripci�n</button></section>
        {notice && <div className="notice" role="status"><ShieldCheck size={17} />{notice}<button onClick={() => setNotice('')} aria-label="Cerrar mensaje"><X size={15} /></button></div>}
        {active === 'overview' && <Overview subscriptions={subscriptions} clients={clients} onNavigate={setActive} />}
        {active === 'clients' && <Clients clients={visibleClients} />}
        {active === 'services' && <Services />}
        {active === 'subscriptions' && <Subscriptions subscriptions={subscriptions} />}
        <footer className="page-footer"><span>� 2026 StreamingGestor</span><span>Panel de administraci�n <i /> Sistema activo</span></footer>
      </div>
    </main>
    {showForm && <div className="modal-backdrop" onMouseDown={(event) => event.target === event.currentTarget && setShowForm(false)}><section className="modal" role="dialog" aria-modal="true" aria-labelledby="modal-title"><header><div><span className="eyebrow">M�DULO DE SUSCRIPCIONES</span><h2 id="modal-title">Registrar suscripci�n</h2></div><button className="icon-button" onClick={() => setShowForm(false)} aria-label="Cerrar"><X size={19} /></button></header><form onSubmit={addSubscription}><label>Cliente<select name="client">{clients.map((client) => <option key={client.id}>{client.name}</option>)}</select></label><label>Servicio<select name="service">{services.map((service) => <option key={service.name}>{service.name}</option>)}</select></label><div className="form-row"><label>Plan<input name="plan" defaultValue="Mensual" required /></label><label>Valor mensual (COP)<input name="amount" type="number" min="0" defaultValue="24900" required /></label></div><p className="modal-note"><ShieldCheck size={16} /> Los datos se a�aden a la vista local de demostraci�n.</p><div className="modal-actions"><button type="button" className="secondary-button" onClick={() => setShowForm(false)}>Cancelar</button><button className="primary-button" type="submit">Guardar suscripci�n</button></div></form></section></div>}
  </div>;
}

function Overview({ subscriptions, clients, onNavigate }) {
  const stats = [
    { name: 'Clientes registrados', value: '1.248', delta: '+12,8%', note: 'frente al mes pasado', icon: Users, tone: 'purple' },
    { name: 'Suscripciones activas', value: '986', delta: '+8,2%', note: 'frente al mes pasado', icon: CreditCard, tone: 'blue' },
    { name: 'Ingresos del mes', value: '$ 24,8M', delta: '+18,4%', note: 'frente al mes pasado', icon: Activity, tone: 'green' },
    { name: 'Por renovar', value: '34', delta: 'Pr�ximos 7 d�as', note: 'requieren seguimiento', icon: Bell, tone: 'amber' },
  ];
  return <>
    <section className="stats-grid">{stats.map(({ name, value, delta, note, icon: Icon, tone }) => <article className="stat-card" key={name}><div className="stat-top"><span>{name}</span><span className={`stat-icon tint-${tone}`}><Icon size={18} /></span></div><strong className="stat-number">{value}</strong><div className="stat-foot"><b className={tone === 'amber' ? 'warn' : ''}>{delta}</b><span>{note}</span></div></article>)}</section>
    <section className="content-grid"><div className="panel"><div className="panel-heading"><div><h2>Suscripciones recientes</h2><p>�ltimos movimientos registrados</p></div><button className="text-link" onClick={() => onNavigate('subscriptions')}>Ver todas </button></div><div className="table-scroll"><table><thead><tr><th>CLIENTE</th><th>SERVICIO</th><th>VALOR</th><th>RENOVACI�N</th><th>ESTADO</th></tr></thead><tbody>{subscriptions.slice(0, 4).map((item, index) => <tr key={`${item.client}-${index}`}><td><ClientCell name={item.client} caption={index % 2 ? 'Suscripci�n personal' : 'Cuenta principal'} /></td><td><div className="service-cell"><ServiceMark name={item.service} />{item.service}</div></td><td className="money-cell">{item.amount}</td><td>{item.date}</td><td><Badge>{item.status}</Badge></td></tr>)}</tbody></table></div><div className="panel-footer"><span>Mostrando {Math.min(4, subscriptions.length)} registros recientes</span><button className="text-link" onClick={() => onNavigate('subscriptions')}>Abrir m�dulo </button></div></div>
      <aside className="panel renewal-panel"><div className="panel-heading"><div><h2>Renovaciones pr�ximas</h2><p>Seguimiento de esta semana</p></div><MoreDots /></div><div className="renewal-list">{clients.slice(0, 4).map((client, index) => <div className="renewal-item" key={client.id}><Avatar initials={client.initials} small /><span><strong>{client.name}</strong><small>{index % 2 ? 'Spotify � Individual' : 'Netflix � Premium'}</small></span><time>{client.renewal}</time></div>)}</div><button className="renewal-cta" onClick={() => onNavigate('clients')}>Ver calendario de renovaciones </button></aside></section>
    <section className="quick-row"><span className="quick-icon"><Clapperboard size={17} /></span><span className="quick-copy"><strong>Gestiona tus servicios</strong><small>Consulta planes, tarifas y disponibilidad.</small></span><button className="secondary-button" onClick={() => onNavigate('services')}>Ir a servicios </button><span className="online-pill"><i /> Todos los m�dulos operativos</span></section>
  </>;
}
function ClientCell({ name, caption }) {
  const initials = name.split(' ').map((part) => part[0]).slice(0, 2).join('');
  return <div className="client-cell"><Avatar initials={initials} small /><span><strong>{name}</strong><small>{caption}</small></span></div>;
}
function Clients({ clients }) {
  return <section className="panel module-panel"><div className="panel-heading"><div><h2>Directorio de clientes</h2><p>Informaci�n de las cuentas registradas</p></div><span className="result-count">{clients.length} resultados</span></div><div className="table-scroll"><table><thead><tr><th>CLIENTE</th><th>ID CLIENTE</th><th>PLAN</th><th>PR�XIMA RENOVACI�N</th><th>ESTADO</th></tr></thead><tbody>{clients.map((client) => <tr key={client.id}><td><ClientCell name={client.name} caption={client.email} /></td><td>{client.id}</td><td>{client.plan}</td><td>{client.renewal}</td><td><Badge>{client.status}</Badge></td></tr>)}</tbody></table>{clients.length === 0 && <p className="empty-state">No hay clientes que coincidan con la b�squeda.</p>}</div><div className="panel-footer"><span>Usa el buscador superior para filtrar la lista.</span><span>Directorio de clientes</span></div></section>;
}
function Services() {
  return <section className="service-grid">{services.map((service) => <article className="panel service-card" key={service.name}><div className="service-card-top"><ServiceMark name={service.name} /><Badge>Activo</Badge></div><h2>{service.name}</h2><p>{service.category}</p><div className="service-card-foot"><span>{service.plans} planes disponibles</span><button>Ver planes </button></div></article>)}</section>;
}
function Subscriptions({ subscriptions }) {
  return <section className="panel module-panel"><div className="panel-heading"><div><h2>Suscripciones registradas</h2><p>Consulta el estado y los pr�ximos cobros</p></div><span className="result-count">{subscriptions.length} registros</span></div><div className="table-scroll"><table><thead><tr><th>CLIENTE</th><th>SERVICIO</th><th>PLAN</th><th>VALOR MENSUAL</th><th>RENOVACI�N</th><th>ESTADO</th></tr></thead><tbody>{subscriptions.map((item, index) => <tr key={`${item.client}-${index}`}><td><ClientCell name={item.client} caption="Suscriptor" /></td><td><div className="service-cell"><ServiceMark name={item.service} />{item.service}</div></td><td>{item.plan}</td><td className="money-cell">{item.amount}</td><td>{item.date}</td><td><Badge>{item.status}</Badge></td></tr>)}</tbody></table></div><div className="panel-footer"><span>Registros de demostraci�n de la interfaz</span><span>StreamingGestor</span></div></section>;
}

