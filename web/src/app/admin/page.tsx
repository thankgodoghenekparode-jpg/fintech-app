import Link from 'next/link';

const queues = [
  ['KYC reviews', 'kyc'], ['Risk alerts and cases', 'risk'], ['Support tickets', 'support'],
  ['Approvals', 'approvals'], ['Disputes', 'card-disputes'], ['Reconciliation exceptions', 'reconciliation'],
];

export default function AdminHome() {
  return <div className="bo-page">
    <header className="bo-header"><div><p className="bo-eyebrow">OPERATIONS / TODAY</p><h1>Work queues</h1><p>Review work assigned to your role. Queue totals appear when the staff API is connected.</p></div><span className="bo-chip">Preview · data unavailable</span></header>
    <div className="bo-notice"><b aria-hidden="true">i</b><span>Staff data is not connected. Counts, deadlines and customer records are intentionally blank until the back-office API provides typed responses.</span></div>
    <section className="bo-queue-grid" aria-label="Work queues">{queues.map(([label, route], index) => <Link className="bo-queue-card" href={`/admin/${route}`} key={route}><span className="bo-queue-icon" aria-hidden="true">{['◷','⌕','✉','⇄','◇','≋'][index]}</span><span><strong>{label}</strong><small>Queue status unavailable</small></span><span className="bo-arrow" aria-hidden="true">↗</span></Link>)}</section>
    <section className="bo-panel"><div className="bo-panel-title"><div><h2>Pending approvals</h2><p>Dual control decisions awaiting an eligible reviewer</p></div><Link href="/admin/approvals">Open inbox →</Link></div><EmptyState title="Approval queue unavailable" detail="The endpoint is documented, but its response schema and staff identity claims are not defined." /></section>
  </div>;
}

function EmptyState({title, detail}: {title:string; detail:string}) {
  return <div className="bo-empty" role="status"><span className="bo-empty-icon" aria-hidden="true">⌁</span><strong>{title}</strong><span>{detail}</span></div>;
}
