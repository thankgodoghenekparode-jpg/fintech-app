import { WorkstreamIntegrationState } from '@/components/workstream-integration-state';

export default async function BusinessPaymentLinksRoute({
  params,
}: {
  params: Promise<{ t: string }>;
}) {
  await params;
  return (
    <WorkstreamIntegrationState
      detail="The Developer 3 payment-link module is included. The host still needs an approved response mapping and business session. Creating or sharing payment links is not connected."
      title="Payment links"
      workstream="Commerce and financial services"
    />
  );
}
