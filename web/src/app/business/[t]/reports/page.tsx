import { WorkstreamIntegrationState } from '@/components/workstream-integration-state';

export default async function BusinessReportsRoute({
  params,
}: {
  params: Promise<{ t: string }>;
}) {
  await params;
  return (
    <WorkstreamIntegrationState
      detail="The Developer 3 reports module is included. Report response and export contracts, business session, and approved data mapping still need to be connected."
      title="Business reports"
      workstream="Commerce and financial services"
    />
  );
}
