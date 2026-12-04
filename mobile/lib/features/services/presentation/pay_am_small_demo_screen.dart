import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sixth_pay_am_small/pay_am_small.dart';

/// A browse-only integration of the supplied Pay Small Small UI.
/// All catalog, vendor, price, and terms data here is synthetic preview data.
class PayAmSmallDemoScreen extends StatelessWidget {
  const PayAmSmallDemoScreen.home({super.key})
      : productId = null,
        vendorId = null;

  const PayAmSmallDemoScreen.product(this.productId, {super.key})
      : vendorId = null;

  const PayAmSmallDemoScreen.vendor(this.vendorId, {super.key})
      : productId = null;

  final String? productId;
  final String? vendorId;

  static const _adapter = _DemoPayAmSmallAdapter();
  static const _copy = PayAmSmallCopy(
    nonProductionNotice: 'Preview only · Sample catalog · No real orders',
  );

  @override
  Widget build(BuildContext context) {
    if (productId case final id?) {
      return ProductDetailPage(
        adapter: _adapter,
        copy: _copy,
        productId: id,
        onOpenVendor: (vendor) =>
            context.push('/services/pay-am-small/vendor/$vendor'),
        onContinue: (option) => _showPreviewNotice(context, option),
      );
    }
    if (vendorId case final id?) {
      return VendorStorefrontPage(
        adapter: _adapter,
        copy: _copy,
        vendorId: id,
        onOpenProduct: (product) =>
            context.push('/services/pay-am-small/product/$product'),
      );
    }
    return MarketplaceHomePage(
      adapter: _adapter,
      copy: _copy,
      onOpenProduct: (product) =>
          context.push('/services/pay-am-small/product/$product'),
      onOpenVendor: (vendor) =>
          context.push('/services/pay-am-small/vendor/$vendor'),
    );
  }

  void _showPreviewNotice(BuildContext context, PasPurchaseOption option) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Preview only'),
        content: Text(
          '${option == PasPurchaseOption.priceLock ? 'Price-lock' : 'Pay in full'} was selected. This demo does not create an order or take a payment.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _DemoPayAmSmallAdapter implements PayAmSmallBrowseAdapter {
  const _DemoPayAmSmallAdapter();

  static const _vendors = <String, ({String name, String about})>{
    'lagos-home': (
      name: 'Lagos Home & Living',
      about: 'Sample home and kitchen catalog for the app preview.',
    ),
    'sunrise-tech': (
      name: 'Sunrise Tech Store',
      about: 'Sample electronics catalog for the app preview.',
    ),
    'everyday-market': (
      name: 'Everyday Market',
      about: 'Sample household essentials catalog for the app preview.',
    ),
  };

  static const _products = <PasMarketplaceProduct>[
    PasMarketplaceProduct(
      id: 'sample-blender',
      title: 'Family size blender',
      vendorId: 'lagos-home',
      vendorName: 'Lagos Home & Living',
      category: 'Home & kitchen',
      priceKobo: 4850000,
      isVerifiedVendor: true,
      availableOptions: {PasPurchaseOption.payInFull, PasPurchaseOption.priceLock},
    ),
    PasMarketplaceProduct(
      id: 'sample-gas-cooker',
      title: 'Two burner gas cooker',
      vendorId: 'lagos-home',
      vendorName: 'Lagos Home & Living',
      category: 'Home & kitchen',
      priceKobo: 6200000,
      isVerifiedVendor: true,
      availableOptions: {PasPurchaseOption.payInFull, PasPurchaseOption.priceLock},
    ),
    PasMarketplaceProduct(
      id: 'sample-smartphone',
      title: 'Everyday smartphone',
      vendorId: 'sunrise-tech',
      vendorName: 'Sunrise Tech Store',
      category: 'Electronics',
      priceKobo: 18950000,
      isVerifiedVendor: true,
      availableOptions: {PasPurchaseOption.payInFull, PasPurchaseOption.priceLock},
    ),
    PasMarketplaceProduct(
      id: 'sample-power-bank',
      title: '20,000 mAh power bank',
      vendorId: 'sunrise-tech',
      vendorName: 'Sunrise Tech Store',
      category: 'Electronics',
      priceKobo: 2750000,
      isVerifiedVendor: true,
      availableOptions: {PasPurchaseOption.payInFull, PasPurchaseOption.priceLock},
    ),
    PasMarketplaceProduct(
      id: 'sample-rice',
      title: 'Long grain rice, 10 kg',
      vendorId: 'everyday-market',
      vendorName: 'Everyday Market',
      category: 'Groceries',
      priceKobo: 2450000,
      isVerifiedVendor: true,
      availableOptions: {PasPurchaseOption.payInFull, PasPurchaseOption.priceLock},
    ),
    PasMarketplaceProduct(
      id: 'sample-school-bag',
      title: 'School backpack',
      vendorId: 'everyday-market',
      vendorName: 'Everyday Market',
      category: 'Essentials',
      priceKobo: 1850000,
      isVerifiedVendor: true,
      availableOptions: {PasPurchaseOption.payInFull, PasPurchaseOption.priceLock},
    ),
  ];

  @override
  Future<List<PasMarketplaceProduct>> loadMarketplace({String? query}) async {
    final normalized = query?.trim().toLowerCase();
    if (normalized == null || normalized.isEmpty) return _products;
    return _products
        .where((product) =>
            product.title.toLowerCase().contains(normalized) ||
            (product.category?.toLowerCase().contains(normalized) ?? false) ||
            product.vendorName.toLowerCase().contains(normalized))
        .toList();
  }

  @override
  Future<PasProductDetail?> loadProduct(String productId) async {
    for (final product in _products) {
      if (product.id == productId) {
        return PasProductDetail(
          product: product,
          vendorRating: 4.7,
          vendorReviewCount: 28,
          deliveryTerms: 'Sample delivery estimate: 3–5 business days.',
          priceLockTerms:
              'Sample preview terms only. Final price and schedule require a live vendor quote.',
        );
      }
    }
    return null;
  }

  @override
  Future<PasVendorStorefront?> loadStorefront(String vendorId) async {
    final vendor = _vendors[vendorId];
    if (vendor == null) return null;
    final products = _products
        .where((product) => product.vendorId == vendorId)
        .toList();
    return PasVendorStorefront(
      id: vendorId,
      name: vendor.name,
      isVerified: true,
      isSuspended: false,
      rating: 4.7,
      reviewCount: 28,
      about: vendor.about,
      deliveryTerms: 'Sample delivery estimate: 3–5 business days.',
      products: products,
    );
  }
}
