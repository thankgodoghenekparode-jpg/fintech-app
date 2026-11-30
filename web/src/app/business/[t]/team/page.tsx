import { WorkstreamIntegrationState } from '@/components/workstream-integration-state';

export default async function BusinessTeamRoute({
  params,
}: {
  params: Promise<{ t: string }>;
}) {
  await params;
  return (
    <WorkstreamIntegrationState
      detail="The Developer 3 team module is included. Team-list and business-verification contracts, role checks, and business session still need to be connected. No team data or actions are enabled here."
      title="Business team"
      workstream="Commerce and financial services"
    />
  );
}
