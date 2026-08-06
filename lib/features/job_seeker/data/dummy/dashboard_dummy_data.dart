import '../../domain/models/dashboard_models.dart';

abstract class DashboardDummyData {
  DashboardDummyData._();

  static List<JobRankingEntry> get jobRankingEntries => jobMatches
      .map(
        (job) => JobRankingEntry(
          rank: job.rank,
          jobTitle: job.title,
          score: job.matchPercent / 100.0,
        ),
      )
      .toList();

  static const List<JobMatch> jobMatches = [
    JobMatch(
      id: 'jm-1',
      rank: 1,
      title: 'Backend Engineer',
      tags: ['Bengaluru', 'Full-time'],
      matchPercent: 91,
      detailBullets: [
        'Strong overlap with your React and Kotlin experience.',
        'Company size matches your preference for small teams.',
        'Visa sponsorship not listed — confirm with recruiter.',
      ],
    ),
    JobMatch(
      id: 'jm-2',
      rank: 2,
      title: 'Java Developer',
      tags: ['Bengaluru', 'Full-time'],
      matchPercent: 87,
      detailBullets: [
        'Good fit on backend APIs and cloud exposure.',
        'Salary band partially aligned with your target range.',
      ],
    ),
    JobMatch(
      id: 'jm-3',
      rank: 3,
      title: 'Senior Android developer',
      tags: ['Hyderabad', 'Hybrid', 'Full-time'],
      matchPercent: 74,
      detailBullets: [
        'Jetpack Compose and Material 3 called out in the JD.',
        'Team ships consumer apps with monthly release trains.',
      ],
    ),
    JobMatch(
      id: 'jm-4',
      rank: 4,
      title: 'Kotlin backend engineer',
      tags: ['Remote — India', 'Contract'],
      matchPercent: 71,
      detailBullets: [
        'Ktor + PostgreSQL stack close to your recent projects.',
        'Contract length 12 months with possible extension.',
      ],
    ),
    JobMatch(
      id: 'jm-5',
      rank: 5,
      title: 'Full stack engineer',
      tags: ['Pune', 'On-site', 'Full-time'],
      matchPercent: 68,
      detailBullets: [
        'React + Spring split matches your full-stack profile.',
        'Commute: office 3 days / week per job description.',
      ],
    ),
    JobMatch(
      id: 'jm-6',
      rank: 6,
      title: 'Mobile engineer (iOS + Android)',
      tags: ['Chennai', 'Hybrid'],
      matchPercent: 64,
      detailBullets: [
        'Cross-platform emphasis; Kotlin Multiplatform mentioned once.',
        'Slightly heavier iOS ownership than your last role.',
      ],
    ),
    JobMatch(
      id: 'jm-7',
      rank: 7,
      title: 'Staff software engineer — platform',
      tags: ['Remote — India', 'Full-time'],
      matchPercent: 61,
      detailBullets: [
        'Leadership scope beyond IC track you selected in preferences.',
        'Strong infra and observability themes align with your CV.',
      ],
    ),
    JobMatch(
      id: 'jm-8',
      rank: 8,
      title: 'DevOps engineer',
      tags: ['Mumbai', 'Full-time'],
      matchPercent: 58,
      detailBullets: [
        'Tilt toward Terraform and Kubernetes vs app development.',
        'Worth a look if you want to stretch into platform reliability.',
      ],
    ),
    JobMatch(
      id: 'jm-9',
      rank: 9,
      title: 'Frontend engineer',
      tags: ['Gurgaon', 'Remote'],
      matchPercent: 55,
      detailBullets: [
        'TypeScript + Next.js heavy; less Kotlin than your typical targets.',
        'Design-system work could be a good learning angle.',
      ],
    ),
    JobMatch(
      id: 'jm-10',
      rank: 10,
      title: 'QA automation engineer',
      tags: ['Bengaluru', 'Hybrid', 'Full-time'],
      matchPercent: 52,
      detailBullets: [
        'Espresso and Compose testing tooling overlaps your Android skills.',
        'Role is test-focused rather than feature delivery.',
      ],
    ),
  ];
}
