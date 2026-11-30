import { DeveloperThreeBusinessDashboard } from '@/components/developer-three-business-dashboard';

export default async function BusinessDashboardRoute({
  params,
}: {
  readonly params: Promise<{ readonly t: string }>;
}) {
  const { t: tenantId } = await params;
  return <DeveloperThreeBusinessDashboard tenantId={tenantId} />;
}
