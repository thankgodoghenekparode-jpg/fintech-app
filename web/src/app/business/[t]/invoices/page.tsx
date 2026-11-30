import { WorkstreamIntegrationState } from '@/components/workstream-integration-state';

export default async function BusinessInvoicesRoute({
  params,
}: {
  params: Promise<{ t: string }>;
}) {
  await params;
  return (
    <WorkstreamIntegrationState
      detail="The Developer 3 invoice module is included. The host still needs an approved invoice response mapping and business session. Invoice creation and reminders are not connected."
      title="Business invoices"
      workstream="Commerce and financial services"
    />
  );
}
