import Link from 'next/link';
import { notFound } from 'next/navigation';

const screens = {
  login: ['Staff sign in', 'W-BO-001', 'Authenticate staff accounts with password and MFA.', 'Authentication is unavailable because the staff sign-in, MFA and session API schemas are not defined.'],
  customers: ['Customer search', 'W-BO-003', 'Find a customer and open a masked customer profile.', 'Customer search response fields and customer detail relationships are not specified.'],
  kyc: ['KYC review queue', 'W-BO-004', 'Review identity cases, supporting documents and decision evidence.', 'KYC list and decision response schemas, reason codes and document access rules are unspecified.'],
  transactions: ['Transactions', 'W-BO-005', 'Search transaction activity and inspect ledger and provider references.', 'Transaction response fields and reversal workflow are not specified.'],
  approvals: ['Approvals inbox', 'W-BO-006', 'Review requests through dual control.', 'Requester identity, payload shape, eligible reviewer rules and decision reason codes are unspecified.'],
  config: ['Configuration', 'W-BO-007', 'Review limits, fees, tiers and proposed changes.', 'Config value schemas, version history and approval workflow are unspecified.'],
  risk: ['Risk alerts and cases', 'W-BO-008', 'Triage alerts and review case activity.', 'Alert and case response shapes and action semantics are unspecified. Restricted reports remain unavailable.'],
  support: ['Support workspace', 'W-BO-009', 'Review customer tickets and linked activity.', 'Ticket, message and SLA response fields are unspecified.'],
  reconciliation: ['Reconciliation', 'W-BO-010', 'Review daily runs, balances and unmatched entries.', 'Run and exception schemas and approval creation behavior are unspecified.'],
  tenants: ['Tenants', 'W-BO-011', 'Review group and business verification status.', 'Tenant detail, trust-level and freeze action schemas are unspecified.'],
  loans: ['Loans console', 'W-BO-012', 'Navigate applications, portfolio, products and settlement.', 'Loan-specific staff APIs are not included in this back-office contract.'],
  escrow: ['Escrow disputes', 'W-BO-013', 'Review escrow cases and dispute progress.', 'Escrow staff APIs and case decision rules are not included in this contract.'],
  rewards: ['Rewards and campaigns', 'W-BO-014', 'Review campaigns, budgets and referral activity.', 'Rewards staff APIs are not included in this contract.'],
  agents: ['Agent network', 'W-BO-015', 'Review agent applications, float and configuration.', 'The integrated agent endpoints do not define response fields or action rules.'],
  reports: ['Reports', 'W-BO-016', 'Browse report definitions and review generated exports.', 'Report catalogue, run status and export schemas are unspecified.'],
  audit: ['Audit log', 'W-BO-017', 'Search staff and system activity.', 'Audit record fields, pagination and export schema are unspecified.'],
  staff: ['Staff and roles', 'W-BO-018', 'Review staff access and role assignments.', 'Staff identity, role, MFA and access management schemas are unspecified.'],
  flags: ['Flags and templates', 'W-BO-019', 'Review feature flags and customer message templates.', 'Template APIs are absent; flag response fields and approval behavior are unspecified.'],
  status: ['System status', 'W-BO-020', 'Review service health, queues and provider availability.', 'No service health endpoint is defined in the provided API contract.'],
  security: ['Staff security', 'W-BO-021', 'Review your staff session, MFA enrollment and security activity.', 'Staff profile, session management and MFA endpoints are referenced but their response schemas and security flows are not defined.'],
  'access-reviews': ['Access reviews', 'W-BO-022', 'Review periodic staff access certifications.', 'Access review endpoints are referenced in the addendum but absent from the API schema.'],
  screening: ['Screening hits', 'W-BO-023', 'Review compliance screening matches and dispositions.', 'Screening endpoints and match response fields are not specified.'],
  'regulatory-reports': ['Regulatory reports', 'W-BO-024', 'Manage restricted regulatory reporting workflows.', 'STR and regulatory-report endpoints and access controls are not defined.'],
  finance: ['Finance overview', 'W-BO-025', 'Review daily finance snapshots.', 'Finance snapshot endpoint and schema are not defined.'],
  'card-disputes': ['Card disputes', 'W-BO-026', 'Review cardholder disputes and supporting evidence.', 'Card dispute endpoint and evidence schema are not defined.'],
  privacy: ['Privacy requests', 'W-BO-027', 'Track privacy and data-subject requests.', 'Privacy request endpoint, verification and fulfillment rules are not defined.'],
  notices: ['Service notices', 'W-BO-028', 'Review service notices and notification templates.', 'Notice and template endpoints and approval rules are not defined.'],
  complaints: ['Complaints', 'W-BO-029', 'Track complaint intake and resolution.', 'Complaint endpoint and resolution workflow are not defined.'],
  blocklist: ['Risk blocklist', 'W-BO-030', 'Review restricted identifiers and blocklist entries.', 'Blocklist endpoint, matching rules and authorization controls are not defined.'],
} as const;

const navigation = [
  ['Overview', '/admin'], ['Customers', '/admin/customers'], ['KYC queue', '/admin/kyc'], ['Transactions', '/admin/transactions'], ['Approvals', '/admin/approvals'], ['Configuration', '/admin/config'], ['Risk cases', '/admin/risk'], ['Support', '/admin/support'], ['Reconciliation', '/admin/reconciliation'], ['Tenants', '/admin/tenants'], ['Loans', '/admin/loans'], ['Escrow', '/admin/escrow'], ['Rewards', '/admin/rewards'], ['Agents', '/admin/agents'], ['Reports', '/admin/reports'], ['Audit log', '/admin/audit'], ['Staff and roles', '/admin/staff'], ['Flags and templates', '/admin/flags'], ['System status', '/admin/status'], ['Staff security', '/admin/security'], ['Access reviews', '/admin/access-reviews'], ['Screening hits', '/admin/screening'], ['Regulatory reports', '/admin/regulatory-reports'], ['Finance', '/admin/finance'], ['Card disputes', '/admin/card-disputes'], ['Privacy requests', '/admin/privacy'], ['Service notices', '/admin/notices'], ['Complaints', '/admin/complaints'], ['Risk blocklist', '/admin/blocklist'],
];

export function generateStaticParams() { return Object.keys(screens).map(section => ({section})); }

export default async function AdminSection({params}: {params: Promise<{section:string}>}) {
  const {section} = await params;
  if (!(section in screens)) notFound();
  const [title, screenId, purpose, detail] = screens[section as keyof typeof screens];
  const login = section === 'login';
  return <div className="bo-layout">
    <aside className="bo-sidebar"><Link href="/" className="bo-brand">SIXTH<span> / ADMIN</span></Link><div className="bo-staff"><span className="bo-avatar">ST</span><span><strong>Staff console</strong><small>Identity unavailable</small></span><span className="bo-dot" aria-label="Not connected" /></div><p className="bo-nav-label">WORKSPACE</p><nav className="bo-nav" aria-label="Back-office navigation">{navigation.map(([label,href]) => <Link key={href} className={href === `/admin/${section}` ? 'bo-nav-active' : ''} href={href}>{label}</Link>)}</nav><p className="bo-nav-label">ACCOUNT</p><Link className={section === 'login' ? 'bo-nav-active' : ''} href="/admin/login">Sign in / MFA</Link></aside>
    <main className="bo-main"><div className="bo-topbar"><span>Staff operations</span><span className="bo-chip">Preview environment</span></div><div className="bo-content"><header className="bo-header"><div><p className="bo-eyebrow">BACK-OFFICE / {screenId}</p><h1>{title}</h1><p>{purpose}</p></div><span className="bo-chip">API unavailable</span></header><div className="bo-notice"><b aria-hidden="true">i</b><span>{detail}</span></div>
      {login ? <LoginPanel /> : <ScreenWorkspace section={section} title={title} />}
      <footer className="bo-footer">Screen specification {screenId} · This preview contains no customer or financial records.</footer></div></main>
  </div>;
}

function ScreenWorkspace({section,title}: {section:string; title:string}) {
  const genericTabs = section === 'customers' ? ['Search','Accounts','Transactions','KYC','Devices','Tickets','Notes','Products']
    : section === 'loans' ? ['Applications','Portfolio','Products','Settlement']
    : section === 'escrow' ? ['Dispute queue','Case review']
    : section === 'rewards' ? ['Campaigns','Budget','Referrals']
    : section === 'agents' ? ['Applications','Float','Configuration']
    : section === 'reports' ? ['Catalogue','Schedules','Download history']
    : section === 'risk' ? ['Alerts','Cases','Restricted reports']
    : section === 'reconciliation' ? ['Daily runs','Exceptions','Balances']
    : section === 'config' ? ['Configuration keys','Draft changes','Version history']
    : section === 'staff' ? ['Staff directory','Roles','MFA status','Access review']
    : section === 'flags' ? ['Feature flags','Message templates','Pending approvals']
    : section === 'status' ? ['Services','Providers','Incidents']
    : section === 'tenants' ? ['Groups','Businesses','Frozen']
    : section === 'support' ? ['Open tickets','Escalated','Resolved']
    : section === 'approvals' ? ['Awaiting review','Submitted by me','Decided']
    : section === 'audit' ? ['Activity search','Exports']
    : section === 'kyc' ? ['Needs review','Missing documents','Decided']
    : section === 'transactions' ? ['Search','Pending','Completed','Failed']
    : ['Queue','Cases','History'];
  const columns = section === 'customers' ? ['Customer','Customer ID','KYC status','Last activity'] : section === 'audit' ? ['Time','Actor','Action','Entity','Outcome'] : section === 'approvals' ? ['Request','Requested by','Submitted','Status'] : section === 'transactions' ? ['Reference','Customer','Amount','Status','Time'] : ['Reference','Category','Status','Updated'];
  const interactiveFilters = ['customers','kyc','transactions','risk','support','reconciliation','tenants','reports','audit','staff','screening','complaints','card-disputes'].includes(section);
  return <>
    <div className="bo-toolbar"><div className="bo-tabs" aria-label={`${title} views`}>{genericTabs.map((tab,i)=><button className={i===0?'bo-tab bo-tab-active':'bo-tab'} type="button" key={tab} disabled>{tab}</button>)}</div><span className="bo-chip">0 records loaded</span></div>
    <section className="bo-panel bo-filter-panel"><div className="bo-panel-title"><div><h2>{section === 'customers' ? 'Customer lookup' : section === 'audit' ? 'Search activity' : `${title} filters`}</h2><p>Filter controls activate when the API response and query fields are specified.</p></div></div><div className="bo-filters"><label>Search<input disabled placeholder={interactiveFilters ? 'Search unavailable' : 'Not available'} /></label><label>From date<input type="date" disabled /></label><label>Status<select disabled defaultValue=""><option value="">All statuses</option></select></label><button type="button" className="bo-button" disabled>Apply filters</button></div></section>
    <section className="bo-panel bo-data-panel"><div className="bo-panel-title"><div><h2>{section === 'customers' ? 'Customers' : section === 'audit' ? 'Audit entries' : title}</h2><p>Records will appear here after a typed API contract and staff access are available.</p></div><span className="bo-chip">Not connected</span></div><div className="bo-table-wrap"><table className="bo-table"><thead><tr>{columns.map(col=><th scope="col" key={col}>{col}</th>)}</tr></thead><tbody><tr><td colSpan={columns.length}><div className="bo-empty"><span className="bo-empty-icon" aria-hidden="true">⌁</span><strong>No records to display</strong><span>Connect the documented endpoint with its response schema to load this view. No sample customer, transaction, or case data is being shown.</span></div></td></tr></tbody></table></div></section>
    <section className="bo-panel bo-action-panel"><div><h2>Actions and review</h2><p>Actions require authenticated staff identity, authorization rules, audit logging and documented request payloads.</p></div><div className="bo-action-buttons">{(section==='customers'?['Lock customer','Request reversal','Unmask']:section==='kyc'?['Approve','Request documents','Reject']:section==='approvals'?['Approve','Reject']:section==='risk'?['Allow','Step up','Hold','Block','Report']:section==='reconciliation'?['Resolve exception']:section==='staff'?['Invite staff','Deactivate']:section==='reports'?['Generate report']:['Submit change','Export']).map(action=><button className="bo-button" disabled type="button" key={action}>{action}</button>)}</div></section>
  </>;
}

function LoginPanel() {
  return <section className="bo-panel bo-login"><div className="bo-panel-title"><div><h2>Staff authentication</h2><p>Sign-in and MFA require the production identity service.</p></div><span className="bo-chip">Unavailable</span></div><form className="bo-login-form"><label>Work email<input type="email" autoComplete="username" disabled placeholder="name@company.com" /></label><label>Password<input type="password" autoComplete="current-password" disabled placeholder="Enter your password" /></label><label>Multi-factor code<input inputMode="numeric" autoComplete="one-time-code" disabled placeholder="6-digit code" /></label><div className="bo-notice"><b aria-hidden="true">i</b><span>No sign-in is simulated. Staff sessions, MFA verification and lockout controls must be connected before access can be granted.</span></div><button className="bo-button bo-button-primary" disabled type="submit">Sign in</button></form></section>;
}
