Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301502;
	b=1EZwRHd+h8cXaE2yEZah1YAZDd204xksgyceoy9sUAG+rXjmEauDgXW9rkdOEHWUR4HD
	 YpCcY8ErsaNotjmvHDktTpPBZQkCH/4O93Kua7dX3Yfdm3CSFl+M5u9PoxsNpX7ZMaXuQ
	 6nyOAqf5X6JEIct7VXBHh9CO+UPqemTYT9chbnwTyZGM1MYCzVYly3hgXIAZdECUcg9fS
	 iQKZu3V0LuwSyUEu5xE7Cj2mKWH7d4NluRmtFw7eUeYRzKD8hRG40fYCkuRX+1EH1m6Bc
	 kCthdJelOlVNcvgnQLtq/q5BnkrZ02+5AxS+3PGV8J/ERXadJ2AGZ+SZND5KswSJ6FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301502;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NY0xs9Kr7NW/A74i+IctuCTOKec68aItYKMQoZQRy40=;
	b=rsaN0WOyX3j90qXb80+bOW+bLvFZmMwkSAh/SapwpM/bpipaTIzFfmCQFKz3DoLYVrgK
	 cFBrO1EN3HWco+OnqoTKzsuNSPoNiA9SxKlcFnpyTZMesrU2iVku++/2KSMbuNj7HCF8e
	 DIzRXJgeAyMjYeU6HEBXQDXfcS0HI1eJZk+x32+oSsvW3es68SkRXz5m9Pd9lEhxwbu0y
	 n5pbxn5x/cYvvAhogpWK9ewjyKdSmGd6IaZCu0CGo0N+jshs5cz63xXsjsw3TTzIpxXnB
	 7+9EnAi4CphSX3PS/j+Db5oM+pMuH1g0hAa6JZEpMA2E7BbY/z7hbd2bLLldsrwTCug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KGBXpNeE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012036.outbound.protection.outlook.com [40.107.209.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999ED606A31D;
	Tue, 15 Dec 2026 02:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 999ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KGBXpNeE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qX91Usc/VpYnOuQDLNtH/4N5we3niIKwQPmN2JmzldS8Z/IdU7x3ilfrlLuVzOMnuG8uGqn+KxE3fJt1WuVdsUKnwqFbm9OwbK+efol15tE33hz30zk4SKTv17ctxvDhYQdgxvjWJy99pSZfv0ufP170ortFNGkzZfftI7xeErdAHgy+MKasRKqBfsYBV/2DzlSxbbm93el4uwY8g8KMsmr879jYvLPzaE65qojzFtXSwpJPSdcEh+JLM75Y8ZkFbt/lZspXxoiyiFFUibfLqd8r5H9UwjdhvKAjwHCw26CCFjV0RNg+vZlQyFpr6jk36x2ChPIn0vK0DV+oyU/FKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NY0xs9Kr7NW/A74i+IctuCTOKec68aItYKMQoZQRy40=;
 b=t+wU7kLp+S3QDpCaMyLFtV5tGn3ex3b1RVdjeNVG4Cq5Myl7nYqgw+dBfDRMw5rI+pIAz52LYAkXUZZKnlW9nDBb7qaPpYPrwDjKWpsiEfKjR9/N+raBXg9J33pvn2N9+ur6xOgHg6wLzCIjUGQEkVBGfWYcHIjzpp2SI66QUexAAutrOpl8GIV7jEvUST6JAecAGY6+stjZsABgyjMXcd08LOHjegQCi/lX/8/pnit2opBrlaA6m7BC1ETXLECPikiUVWdBBW3hIuVCxEtUVsmSQwnrLBjNiSSOc/iFY2ktbIScErukPUsHEJO+HJ1AwH/DsfjEYsuYqguDeWp5Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NY0xs9Kr7NW/A74i+IctuCTOKec68aItYKMQoZQRy40=;
 b=KGBXpNeEukS/UiUeYfay6xDluVrIvUDsd1uCbUFXnO6vke4CAaXzPKDBMBytntVkbbA+0YNIZQJRcZVldlxQiQsUpL3UnQlKgRmDPaAGkVTmMYLAD8ORJewupbuXwAOlDhcHn66+anFX02ID0jZFzg0ni63fn/NekwgAegM+SQ6OcAjjbTJN85Fxjj9XB5ua40kQFuMRJjeBY/xTzn55NzD9loG31hFWODt2OYoKiW/29HhdxF6WcfQ66r6VlJYuqNAQGXTCS+ugD+XBLKWWRgRyQhrn+ovEeGT1OC8nVB/orSwdyDV4XK0GkPzpxzqIyi4neNY7ZxBF3HMzwTQ0hg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ2PR12MB9005.namprd12.prod.outlook.com (2603:10b6:a03:53d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 02:24:52 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:24:51 +0000
From: Yury Norov <ynorov@nvidia.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Yury Norov <ynorov@nvidia.com>,
	Yury Norov <yury.norov@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrea Righi <arighi@nvidia.com>,
	Ben Segall <bsegall@google.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Ilya Leoshkevich <iii@linux.ibm.com>,
	Johan Hovold <johan@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
	Mel Gorman <mgorman@suse.de>,
	Mete Durlu <meted@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sven Schnelle <svens@linux.ibm.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-s390@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: [PATCH v2 0/6] Harden preferred CPU management against hotplug
Date: Mon, 14 Dec 2026 21:24:42 -0500
Message-ID: <20261215022449.1757605-1-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN0PR04CA0036.namprd04.prod.outlook.com
 (2603:10b6:408:e8::11) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|SJ2PR12MB9005:EE_
X-MS-Office365-Filtering-Correlation-Id: fe12da09-e864-48d9-a8dd-08df5a529934
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|7416014|376014|18002099003|10067099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|261022113327099003|261021123027099003|261026121527099003|261022105027099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	AX09Gsz2xLTCS/c/rYrbJBdFkNGz6rNEJKbuWR9W8xgQZOCVWfD5MRrEF485bakSkHJxuuZajfh7hkKb4sUubbn8VYgd0SfE1X2pQ3G4EKJCTNaypJeVhki/H+wxvj8E2Pba1jm9CcXqsyVUC2ifggcymt7kpFIgyu+z5w5/0McKKMNt7sYLcJHAKlaA+dFZW/jQulF3dTMtNlUBJ82OHkXLlXG+gE/iSH0yk9918y+zmUYLCWTIL5xzM3qZvdWI8OOpWR9YEzAstrUWH0TqHbSvWEoXihOZRZgIRSmj9i8Pgez95PpfxiOZJNWcvW3Q+f33Ik31ZrOMrKIOHRFzUDtnpjifOzB0zmyCLny2pRzbr9XsybCrBT5ljBleXBX/BIAOkSLoVzbxlE1FhZ/AS1BjmqWtL2djmQ/zk/WHW+x5bEgMPeTSpOihKk1BSVUldRsaH69YHSsj+epaczRABufyuH5O2Y3bVdEKKs8wam1QxDTyvFfzPaDF0cL79qf8l6cYug8czozWBKOsZmJmV9SOnpDH5v5JYTo4MY4+gP4+2893WO9roFfGN0h2AmZA01TAMOa5fWbXX6MSLyxP8ro/MmFsvsI7hLOoel+1By5Zh8S1HQiXSkZ8KopYuBCK3gEomrSTfMTMR/Xt8DqjDUHXwOuPeGwd2iJ5DZ6fAUE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(7416014)(376014)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022113327099003)(261021123027099003)(261026121527099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VcJfIFIVa+j3/3QQY5cdRHfr4NLzzbr8Lm7/8nMFStmQ7fHEc41MUSNP9LYm?=
 =?us-ascii?Q?jDRe3v/xmV/IloiFrBoxLf9EviEMINtRT78QpZJ9CuH0yNPv1hta/YI1Xui7?=
 =?us-ascii?Q?k9VHp9fdh7/4aY1+W9vSc1Cg2KH2H3oJ7UTFQHHB0DVHtH8NZOxsTa5iz6Io?=
 =?us-ascii?Q?PdjBHCSATG4v2o9xvTobIkEOp2Jl6HWxec9Cuai72KayMK3G6dEkhGN33K11?=
 =?us-ascii?Q?GKnHlBhvDS78DfX7XYWEcMQOSTn6QUZW3Sec07llDZmjA8HVtAC52LOf3uif?=
 =?us-ascii?Q?6ZJdGJLfmBgdeU851grmoMko0jhatirCC16OFl2vS35s6j6eHysDc+348UUQ?=
 =?us-ascii?Q?hFRDwggSlrhj+8mAas1BL9WXY/jZ/MnlMCLcUVkbnaBRyJ6m7/CfiOOWLmeg?=
 =?us-ascii?Q?/jgkmlJgIGCb3OnjeJAet8/yfOaFEkcmNdtYd0Y++VLn0qnGjCMPBNtxHXk4?=
 =?us-ascii?Q?l92r6exoiZKDhVqClEWQ1lnDImn5L/kf4t5DhsXvwoO6R9WdGZZZ5u8mejvo?=
 =?us-ascii?Q?stfJHsw362QCqFVXYHMc16M6nbCtYXWqctH+uEjLxX8i7oEvAEcIN3Xltiqj?=
 =?us-ascii?Q?Lv1fT8qG5uT7dUZ33Dfwhqdwq8kNDWVS3iqmUbS2Ym9uBncFOob9i3qPMmlA?=
 =?us-ascii?Q?e6psVsqhSyyEbRH1nNn8aB2odIpODFumVbeJf/0K1D2Ztrh+uiG8Rx7bIb3N?=
 =?us-ascii?Q?H5p2fRCqwD1GefDUertrbZow4IM0Gp/iNYNYRtun7F+Lh3R0HhZY29ytEn0H?=
 =?us-ascii?Q?ARA5bWlY1fC1COg4qIz+9lInVAR9YFRTql72185qV7plNkeyRe4zLJBc6eJK?=
 =?us-ascii?Q?Wej6jLknZqfY16u/nyC6gaBp7EjLBnvfoS2DAqQT4jpBeE1R0iN5ejoRuqGH?=
 =?us-ascii?Q?M7f+p6K6JUZgjH+scmsJ5zRdJyhZ3+FVPsNT4ojTr10xuR6Qpwe6uel8gI/M?=
 =?us-ascii?Q?iYIyW5FCJmREPVb7N8zscTOYlAQY0FyTSGvX7zoh1Pbt9Ler5efrtdojkW3q?=
 =?us-ascii?Q?1VtmC2LulJbNlDRwhuJ7fI+XGnEk+rum1dqV/piHOK2UeomiIjHxc7OL+qsM?=
 =?us-ascii?Q?3CePUvWAzZM2xDmt3c0bDuqxOqRSKNzoQki2wQgoHExrC3Y53aRQOII8L008?=
 =?us-ascii?Q?kHZtfP8OcZyT2PhHrRtN3jMNAQj0h5dHIs1/FnopDEgTtYOa8VfRbq7mEGsY?=
 =?us-ascii?Q?iOKbsYRnYyrfzEuVQKAYQPwNTfm7Hh5L15tUWdAQMpOG+lednn4m2LKo8UFd?=
 =?us-ascii?Q?SMLi+4RkGkUkxwNLOgZjYxFc/gVyP47wEenSOOPKYv3E4eRpjtrSZnuqrenL?=
 =?us-ascii?Q?Rlg5dEkh2Z1n4R2GwKCpQg2zarQRAusJfH57OMlO6JRw8AV9Jurj4rU/n/nS?=
 =?us-ascii?Q?qhmsjUzFDrWI26K74afPG3/yWHpDqE+N1T/b/NO56ZKSL6dC5rWjcVmHjsnA?=
 =?us-ascii?Q?uUzEpfoKOzZqYWBXNtclR4uAwjWcNl4mW5YgiaybhoGkoLRtajPcoWNJcJkb?=
 =?us-ascii?Q?T20pwkGdHmGoAPw6rYZAdYlMe8GSKQP2njz8Hb1jvNWC3I9XcqR39D6BRrIR?=
 =?us-ascii?Q?vGPaJxF2CDYlF2fSkVapx4mXWyYOPFClXUCveDOXFOJrEFp7RNT5zfaqOi8W?=
 =?us-ascii?Q?codKc2p57Uk8kpKimWimFkeD6kIQUPGoISzIDWdP9tM669ydU6sccxLTiN3/?=
 =?us-ascii?Q?Q9tYlm0lgQG+LFMDtTAjifQlpf8hbHvUP08sn6conbympampRtbHPgDnUHR3?=
 =?us-ascii?Q?EwK2x7S/bkXZJlR7LMrQG9ivCOIPG9pJc9uvuXgjexJu/ghD1UUY?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe12da09-e864-48d9-a8dd-08df5a529934
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:24:51.7643
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i+eAz4LKgvc3UgbTBYZP4msazF5rf26J8pI30u92O7hDF2oD0DAG+kEpFXhYpDSuNv2JwU7127NZruFN97L6fA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9005

On top of tip sched/core.

Fix races between preferred CPU management and CPU hotplug.

Patches 1-2 address the case where offlining the last preferred CPU
leaves the preferred mask empty, effectively disabling fair load
balancing until the steal governor restores the mask. Make the
scheduler restore it immediately.

Patch 3 fixes a race between CPU hotplug and the governor while it
samples steal time, updates the preferred mask or validates the
result. Serialize the entire governor loop against CPU hotplug.

Patches 4-5 prevent CPU hotplug between samples from distorting the
calculated steal ratio and triggering unnecessary changes to the
preferred mask.

The last patch cleans up the driver and warns if the preferred mask
is invalid now that the scheduler handles CPU hotplug.

This series incorporates the hotplug-related changes from [1]. The
preferred CPU write interface and policy ownership changes are left
for a separate series.

v1: https://lore.kernel.org/all/20261113184257.621707-1-ynorov@nvidia.com/
v2:
 - Focus the series on CPU hotplug fixes. Defer cpu_preferred_mutex
   and the preferred CPU policy ownership interface to the sysfs
   follow-up (Shrikanth).
 - Restore the preferred mask before printing the hotplug notice.
 - Explain why cpus_read_lock() must cover the entire governor loop
   (Shrikanth).
 - Drop the duplicate empty-mask WARN_ON() in decrease_preferred_cpus()
   (Shrikanth).
 - Use system_percpu_wq for both mod_delayed_work() calls, matching
   the workqueue used by schedule_delayed_work() (Sashiko).
 - Add QEMU/KVM measurements demonstrating the steal ratio distortion
   caused by CPU hotplug (Shrikanth).
 - Drop "stopping" from the error messages because CPU hotplug can
   restart sampling.
 - Reorder patches to put sampling serialization before the elapsed-time
   cleanup and the warning cleanup after the sampling restart.

[1] https://lore.kernel.org/all/20261101192203.6979-1-ynorov@nvidia.com/

Yury Norov (6):
  cpumask: add reset_preferred_cpumask() helper
  sched: restore preferred CPUs when hotplug removes the last one
  virt: steal_governor: serialize sampling against CPU hotplug
  virt: steal_governor: remove the minimum elapsed-time check
  virt: steal_governor: restart sampling immediately after CPU hotplug
  virt: steal_governor: warn on invalid preferred CPU masks

 drivers/virt/steal_governor.c | 77 +++++++++++++++++++++--------------
 include/linux/cpumask.h       | 13 ++++++
 kernel/sched/core.c           |  8 ++++
 3 files changed, 68 insertions(+), 30 deletions(-)

-- 
2.53.0

