'use client';

import { BusinessDashboardPage } from '@sixth-bank/merchant-tools-web';
import type {
  BusinessDashboardAdapter,
  DashboardCopy,
} from '@sixth-bank/merchant-tools-web';

const adapter: BusinessDashboardAdapter = {
  async loadDashboard() {
    // The API documents GET /business/home without a response schema. Keep all
    // financial figures hidden until the host has an approved response mapper.
    return { state: 'restricted' };
  },
};

const copy: DashboardCopy = {
  eyebrow: 'MERCHANT TOOLS',
  title: 'Business dashboard',
  subtitle: 'Your business overview',
  loading: 'Loading business overview',
  retry: 'Retry',
  errorTitle: 'Dashboard unavailable',
  errorBody: 'The business overview could not be loaded.',
  restrictedTitle: 'Business data is not connected yet',
  restrictedBody:
    'This dashboard is waiting for an approved API response mapping and business workspace selection.',
  sales: 'Sales',
  fees: 'Fees',
  refunds: 'Refunds',
  outstandingInvoices: 'Outstanding invoices',
  chartTitle: 'Sales activity',
  chartDescription: 'Business activity will appear when the host data is connected.',
  recentActivity: 'Recent activity',
  activityTitle: 'Activity',
  activityAmount: 'Amount',
  activityStatus: 'Status',
  activityTime: 'Time',
  emptyTitle: 'No dashboard data',
  emptyBody: 'Business figures are not available yet.',
  noActivity: 'No activity is available.',
  viewReports: 'View reports',
  viewInvoices: 'View invoices',
  viewDetails: 'View details',
};

export function DeveloperThreeBusinessDashboard({
  tenantId,
}: {
  readonly tenantId: string;
}) {
  return <BusinessDashboardPage adapter={adapter} copy={copy} tenantId={tenantId} />;
}
