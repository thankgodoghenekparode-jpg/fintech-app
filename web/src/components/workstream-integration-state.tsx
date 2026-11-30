type WorkstreamIntegrationStateProps = {
  readonly title: string;
  readonly workstream: string;
  readonly detail: string;
};

export function WorkstreamIntegrationState({
  title,
  workstream,
  detail,
}: WorkstreamIntegrationStateProps) {
  return (
    <main className="page-shell">
      <header className="topbar">
        <a className="brand" href="/">Sixth Bank</a>
        <span className="eyebrow">{workstream}</span>
      </header>
      <section className="welcome">
        <p className="eyebrow">Integrated route</p>
        <h1>{title}</h1>
        <div className="notice notice-info" role="status">
          <span className="notice-mark" aria-hidden="true">i</span>
          <span>{detail}</span>
        </div>
      </section>
    </main>
  );
}
