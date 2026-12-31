import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/app_colors.dart';

/// Provides the ten curated Indian civic categories offline.
class CivicCategoryService {
  const CivicCategoryService();

  static const List<CivicCategory> categories = [
    CivicCategory(
      id: 'constitution',
      number: 1,
      title: 'Indian Constitution',
      subtitle: 'Preamble, making of the Constitution, and core features.',
      icon: Icons.gavel_outlined,
      accentColor: AppColors.navyBlue,
      lessonCount: 6,
      keyTopics: ['Constituent Assembly', 'Preamble', 'Federal Features', 'Amendments'],
    ),
    CivicCategory(
      id: 'fundamental-rights',
      number: 2,
      title: 'Fundamental Rights',
      subtitle: 'Constitutional protections guaranteed under Articles 12–35.',
      icon: Icons.balance_outlined,
      accentColor: AppColors.saffronDeep,
      lessonCount: 6,
      keyTopics: ['Right to Equality', 'Right to Freedom', 'Religious Freedom', 'Writs & Remedies'],
    ),
    CivicCategory(
      id: 'duties-dpsp',
      number: 3,
      title: 'Fundamental Duties & DPSP',
      subtitle: 'Citizen duties under Article 51A and Directive Principles.',
      icon: Icons.volunteer_activism_outlined,
      accentColor: AppColors.green,
      lessonCount: 5,
      keyTopics: ['11 Fundamental Duties', 'Welfare State Goals', 'Environmental Duty', 'Gandhian Principles'],
    ),
    CivicCategory(
      id: 'union-executive',
      number: 4,
      title: 'Union Executive',
      subtitle: 'Roles of the President, Vice President, and Prime Minister.',
      icon: Icons.account_balance_outlined,
      accentColor: AppColors.navyBlue,
      lessonCount: 5,
      keyTopics: ['President of India', 'Prime Minister', 'Council of Ministers', 'Attorney General'],
    ),
    CivicCategory(
      id: 'parliament',
      number: 5,
      title: 'Parliament & Legislation',
      subtitle: 'Lok Sabha, Rajya Sabha, and how bills become laws.',
      icon: Icons.assured_workload_outlined,
      accentColor: AppColors.saffronDeep,
      lessonCount: 6,
      keyTopics: ['Lok Sabha', 'Rajya Sabha', 'Money Bills', 'Parliamentary Sessions'],
    ),
    CivicCategory(
      id: 'judiciary',
      number: 6,
      title: 'Indian Judiciary',
      subtitle: 'Supreme Court, High Courts, and judicial review.',
      icon: Icons.policy_outlined,
      accentColor: AppColors.green,
      lessonCount: 5,
      keyTopics: ['Supreme Court', 'High Courts', 'PIL & Judicial Review', 'District Courts'],
    ),
    CivicCategory(
      id: 'local-government',
      number: 7,
      title: 'State & Local Government',
      subtitle: 'State assemblies, Panchayati Raj, and municipal governance.',
      icon: Icons.location_city_outlined,
      accentColor: AppColors.navyBlue,
      lessonCount: 5,
      keyTopics: ['Governor & CM', 'Gram Sabha', '73rd Amendment', 'Municipal Corporations'],
    ),
    CivicCategory(
      id: 'elections',
      number: 8,
      title: 'Elections & Democracy',
      subtitle: 'Election Commission, voting rights, and fair representation.',
      icon: Icons.how_to_vote_outlined,
      accentColor: AppColors.saffronDeep,
      lessonCount: 5,
      keyTopics: ['Election Commission', 'Universal Adult Franchise', 'Model Code', 'EVM & VVPAT'],
    ),
    CivicCategory(
      id: 'public-admin-rti',
      number: 9,
      title: 'Public Administration & RTI',
      subtitle: 'Civil services, accountability, and Right to Information.',
      icon: Icons.fact_check_outlined,
      accentColor: AppColors.green,
      lessonCount: 4,
      keyTopics: ['UPSC & Civil Services', 'RTI Act 2005', 'Citizen Charters', 'Lokpal & Ombudsmen'],
    ),
    CivicCategory(
      id: 'citizen-welfare',
      number: 10,
      title: 'Citizen Responsibilities & Welfare',
      subtitle: 'Civic ethics, consumer protection, and public welfare laws.',
      icon: Icons.groups_outlined,
      accentColor: AppColors.navyBlue,
      lessonCount: 5,
      keyTopics: ['Consumer Rights', 'Road & Public Safety', 'Tax Responsibilities', 'Social Welfare'],
    ),
  ];

  List<CivicCategory> getAll() => categories;

  CivicCategory? getById(String id) {
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  List<CivicCategory> search(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return categories;
    return categories.where((category) {
      return category.title.toLowerCase().contains(normalized) ||
          category.subtitle.toLowerCase().contains(normalized) ||
          category.keyTopics.any((t) => t.toLowerCase().contains(normalized));
    }).toList();
  }
}
