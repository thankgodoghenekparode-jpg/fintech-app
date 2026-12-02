import Link from 'next/link';

type AppLink = { label: string; href: string };
type Workspace = { id: string; icon: string; title: string; description: string; status: string; links: AppLink[] };

const workspaces: Workspace[] = [
  {
    id: 'groups', icon: '◎', title: 'Group banking', description: 'Cooperatives, Ajo / Esusu and community administration.', status: 'Developer 2 · Web screens',
    links: [
      { label: 'Cooperative dashboard', href: '/group/sample-cooperative/dashboard' },
      { label: 'Ajo / Esusu organizer', href: '/group/sample-cooperative/ajo' },
      { label: 'Members', href: '/group/sample-cooperative/members' },
      { label: 'Join requests', href: '/group/sample-cooperative/join-requests' },
      { label: 'Contributions and arrears', href: '/group/sample-cooperative/contributions' },
      { label: 'Loan applications', href: '/group/sample-cooperative/loan-applications' },
      { label: 'Loans portfolio', href: '/group/sample-cooperative/loans' },
      { label: 'Shares and dividends', href: '/group/sample-cooperative/shares' },
      { label: 'Rules and settings', href: '/group/sample-cooperative/rules' },
      { label: 'Admins and roles', href: '/group/sample-cooperative/admins' },
      { label: 'Reports', href: '/group/sample-cooperative/reports' },
      { label: 'Withdrawals', href: '/group/sample-cooperative/withdrawals' },
      { label: 'Announcements and meetings', href: '/group/sample-cooperative/hub' },
      { label: 'Audit trail', href: '/group/sample-cooperative/audit' },
      { label: 'Verification', href: '/group/sample-cooperative/verification' },
    ],
  },
  {
    id: 'revenue', icon: '↗', title: 'Revenue collection', description: 'Manage collection items, payers and field operations.', status: 'Developer 2 · Web screens',
    links: [
      { label: 'Dashboard', href: '/collector/sample-organization/dashboard' },
      { label: 'Collection items', href: '/collector/sample-organization/items' },
      { label: 'Payers', href: '/collector/sample-organization/payers' },
      { label: 'Collections', href: '/collector/sample-organization/collections' },
      { label: 'Field collection', href: '/collector/sample-organization/field' },
      { label: 'Settlement', href: '/collector/sample-organization/settlement' },
      { label: 'Reports', href: '/collector/sample-organization/reports' },
      { label: 'Verification', href: '/collector/sample-organization/verification' },
    ],
  },
  {
    id: 'agents', icon: '⌂', title: 'Agent network', description: 'Review agent operations, float and configuration.', status: 'Developer 2 · Web screens',
    links: [
      { label: 'Agents and applications', href: '/backoffice/agents' },
      { label: 'Float management', href: '/backoffice/agents/float' },
      { label: 'Agent configuration', href: '/backoffice/agents/config' },
    ],
  },
  {
    id: 'business', icon: '▣', title: 'Business and merchant tools', description: 'Business dashboard and merchant workspace sections.', status: 'Developer 3 · Some sections need adapters',
    links: [
      { label: 'Business dashboard', href: '/business/preview/dashboard' },
      { label: 'Team', href: '/business/preview/team' },
      { label: 'Invoices', href: '/business/preview/invoices' },
      { label: 'Payment links', href: '/business/preview/links' },
      { label: 'Reports', href: '/business/preview/reports' },
    ],
  },
  {
    id: 'backoffice', icon: '◈', title: 'Staff back-office', description: 'Operations, customer support, risk and compliance screens.', status: 'Developer 1 · Screens available; staff API/auth pending',
    links: [
      { label: 'Work queues', href: '/admin' },
      { label: 'Staff sign in and MFA', href: '/admin/login' },
      { label: 'Customers', href: '/admin/customers' },
      { label: 'KYC queue', href: '/admin/kyc' },
      { label: 'Transactions', href: '/admin/transactions' },
      { label: 'Approvals', href: '/admin/approvals' },
      { label: 'Configuration', href: '/admin/config' },
      { label: 'Risk alerts and cases', href: '/admin/risk' },
      { label: 'Support workspace', href: '/admin/support' },
      { label: 'Reconciliation', href: '/admin/reconciliation' },
      { label: 'Tenants', href: '/admin/tenants' },
      { label: 'Loans console', href: '/admin/loans' },
      { label: 'Escrow disputes', href: '/admin/escrow' },
      { label: 'Rewards and campaigns', href: '/admin/rewards' },
      { label: 'Agents', href: '/admin/agents' },
      { label: 'Reports', href: '/admin/reports' },
      { label: 'Audit log', href: '/admin/audit' },
      { label: 'Staff and roles', href: '/admin/staff' },
      { label: 'Flags and templates', href: '/admin/flags' },
      { label: 'System status', href: '/admin/status' },
      { label: 'Staff security', href: '/admin/security' },
      { label: 'Access reviews', href: '/admin/access-reviews' },
      { label: 'Screening hits', href: '/admin/screening' },
      { label: 'Regulatory reports', href: '/admin/regulatory-reports' },
      { label: 'Finance overview', href: '/admin/finance' },
      { label: 'Card disputes', href: '/admin/card-disputes' },
      { label: 'Privacy requests', href: '/admin/privacy' },
      { label: 'Service notices', href: '/admin/notices' },
      { label: 'Complaints', href: '/admin/complaints' },
      { label: 'Risk blocklist', href: '/admin/blocklist' },
    ],
  },
];

export default function HomePage() {
  return (
    <main className="hub-page" id="top">
      <header className="hub-topbar">
        <Link className="hub-brand" href="/" aria-label="Sixth Bank app hub"><span className="hub-brand-mark">S</span><span>Sixth Bank</span></Link>
        <nav className="hub-toplinks" aria-label="Main navigation">
          <a href="#workspaces">Workspaces</a><a href="#mobile">Mobile app</a><a href="#about">About this build</a>
        </nav>
        <span className="hub-preview-badge"><i /> Consolidated preview</span>
      </header>

      <section className="hub-hero">
        <div className="hub-hero-copy">
          <p className="hub-kicker">FINTECH APP · WORKSPACE DIRECTORY</p>
          <h1>Everything in<br /><span>one workspace.</span></h1>
          <p className="hub-lede">Choose a product area, then open the screen you need. This hub brings the available web work from all three developers together.</p>
          <a className="hub-primary-link" href="#workspaces">Explore workspaces <span aria-hidden="true">↓</span></a>
        </div>
        <div className="hub-hero-art" aria-hidden="true"><div className="hub-orbit hub-orbit-one" /><div className="hub-orbit hub-orbit-two" /><div className="hub-art-card hub-art-card-one"><span>◎</span><b>Group banking</b><small>Cooperatives · Ajo</small></div><div className="hub-art-card hub-art-card-two"><span>▣</span><b>Business tools</b><small>Payments · Reports</small></div><div className="hub-art-card hub-art-card-three"><span>◈</span><b>Staff operations</b><small>Risk · Support · KYC</small></div><div className="hub-art-center">S</div></div>
      </section>

      <section className="hub-notice" id="about"><span className="hub-notice-icon">i</span><div><strong>Preview environment</strong><p>Sign-in, tenant selection, backend data and some product adapters are not connected. Screens that depend on them are marked and keep actions disabled.</p></div><span className="hub-notice-label">Backend integration pending</span></section>

      <section className="hub-workspaces" id="workspaces">
        <div className="hub-section-heading"><div><p className="hub-kicker">BROWSE THE APP</p><h2>Workspaces</h2></div><p>{workspaces.length} product areas <span>·</span> web screens grouped by workflow</p></div>
        <div className="hub-workspace-grid">{workspaces.map((workspace,index)=><article className={`hub-workspace-card hub-card-${workspace.id}`} key={workspace.id}>
          <div className="hub-card-top"><span className="hub-card-icon" aria-hidden="true">{workspace.icon}</span><span className="hub-card-index">0{index+1}</span></div>
          <h3>{workspace.title}</h3><p className="hub-card-description">{workspace.description}</p><p className="hub-card-status"><span />{workspace.status}</p>
          <div className="hub-link-list">{workspace.links.map((item,i)=><Link href={item.href} key={item.href} className={i===0?'hub-feature-link':''}><span>{item.label}</span><span aria-hidden="true">↗</span></Link>)}</div>
        </article>)}</div>
      </section>

      <section className="hub-mobile" id="mobile"><div><p className="hub-kicker">FOR CUSTOMERS ON THE GO</p><h2>Mobile banking</h2><p>The Flutter customer app is a separate mobile application. Run it with Flutter on an Android emulator or connected device; it won’t open inside this browser hub.</p></div><div className="hub-mobile-products"><span>Accounts</span><span>Payments</span><span>Cards</span><span>Savings</span><span>Cooperatives</span><span>More services</span></div><div className="hub-mobile-steps"><strong>Run locally</strong><code>cd mobile</code><code>flutter pub get</code><code>flutter run --dart-define=API_BASE_URL=&lt;backend-url&gt;</code></div></section>

      <footer className="hub-footer"><Link className="hub-brand" href="/"><span className="hub-brand-mark">S</span><span>Sixth Bank</span></Link><span>One hub for the consolidated frontend preview.</span><a href="#top">Back to top ↑</a></footer>
    </main>
  );
}
