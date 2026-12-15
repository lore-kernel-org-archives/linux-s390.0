Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301515;
	b=ukct5uyTDCWEMtAG+tKCr9E5FAH1kPhnqAycaj7VVzN3IvhroDhMIK49foWmYELA3uNB
	 Apf5XxR0cv1RS04QV/2goT6cQoAatxMABV9phaHX+k5UFhbP3GkF3YW/znIzyxENk9zr9
	 xrkvc+/LYUGk4KyM3xarZL5aRBwKn9VK212HpNYKVWAm+6cRdGrwli0E6MexueVtUPst2
	 wIACflP5DmbBhjqyTUa8XHb1K1VUBdu3sYyOzjf6TCiEjxCVYx6H7d4O66nRm6JQ0nYtJ
	 b8B09SMbWkJ4V5mRQM8hNAAbYJcM/4GQeE0tf4w1EF12/Nv/KVhphnBFUTqzYWZXxUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301515;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=YuxcWYr4hPt/N6l2YDlYjSmNEkrD/zgX/EjojgxIa/g=;
	b=ZQAZrjqlwNqcCbWMIBnoHuLO64PsABjPkjKXzGz1EzaqGhHgT9IwKYZN1kcoxh7ObUdH
	 6oQcFdT2cVJCyX2PkSylZTB2qa+Y7A9b5/WAjOwqElmL5RVwvMKjDIax/8uRBisSZg27B
	 eOZEkc+fFiDxGQNA1MDBbzRaj5jLqHr3j5VQ5aSFxDunKyw01nWD0RYrw5xqLuzqjkjWB
	 8Jv0nKpc3PJnfSe0iMm/bWpf9DzVwrJahA5Bh+yW3woaaRQqXzddJLZStkvf6Jav1zHp9
	 rbS9l2l6AK3gX4kc0yTzDBKS9L/0eoo8aYUG70Y5TxJEnQ/381Kp6geR0l6sxuhqKFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cSz9rXNV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.3
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010003.outbound.protection.outlook.com [52.101.56.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FA260A260E;
	Tue, 15 Dec 2026 02:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49FA260A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cSz9rXNV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kefe5RpdkShg71dvhxJn9KxhmqORite3PJORevNhfmOeiwlTuIF/2F9X5/f4d8MnHsRd7xad8SQsjRCAy8Ya8FgE6BK1yKYHaeOEqKo6/zqZBGn424nX4D4+aXA9GrVjNTbYfb2D+UyhQtfjcoP5EqiuWuYiiayZ2ieUdgyym2sNbwWIEmlCwLDOqe0te2B2paJpYMj10PBNNjQbHSFnugqD6nE5vbUys7JFgVyYprKn+wESSL01zQFp/lrbpdjzjHKXCVVoB7+alhJEb9HdyUqLcFnJMs/MA8wiC+9wIpbL7M/3qD+9KvH15QcoiFL9D8ZgC1df7xaReK5X/GNjHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YuxcWYr4hPt/N6l2YDlYjSmNEkrD/zgX/EjojgxIa/g=;
 b=ThhC6jehs9hcSNyp+xs/BZovElb9yW2Cg4B8nc5Uoinp8txpxJoboJxc2+u7OBJ8TRqVSHOd3WskCfjQ9gn06pIEJl8LzDR3T9sh6YUcJ9954XEqj6JlNs9IiFpZ7VMYdGXl9vdlFkZMXpWQH//zLm+IS4+qvUn3+wW+iNCbAAeXmAoAS7AMzMN7gadPDXx6zEwUaJJPRyzVZ75p78iKhzujg9coPGH7+GHfaLUot3K/Y0UbrG95cGskOhFTFm5L54lJnSAlatY/8QUtTzBzr2tUdsaeZs/kmw8TXwf0n88AdaRMPQEI5bJN3Gk2bEO3M9BGFl+5kPwae/hs/6EkzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YuxcWYr4hPt/N6l2YDlYjSmNEkrD/zgX/EjojgxIa/g=;
 b=cSz9rXNVKTok1O8K99gFTIPH/URcLVKUc830SgVWsol6zCVYWtWXeG3wbj/mtXbu2VDTL9D2sJ+tBtUra0UzCKqPSHUg454DW2I7nqLwrqHPxi7h+xTMh7QEBfZ+uIpaTsusPEicsjrcaPJ1+MRJ2Xj/OfhYPtBI5DANQxfWb8v72ULEYbUecOh8UsDAEkTBVSwe6s/uqeENFHa6LNIjrbq7yXDrdMPTZNAmn0TGtS9o/obnDDLIctdYLotX2QEYyNot+idShVjgVO0xlhVtTE5ONYz9wql6Rwk6dBkZHSnUVZxR4BNCVsFnIWQ0SQfxr3Q6eUYIdg/CS5JqTpiwhg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ2PR12MB9005.namprd12.prod.outlook.com (2603:10b6:a03:53d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 02:25:02 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:25:02 +0000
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
Subject: [PATCH v2 6/6] virt: steal_governor: warn on invalid preferred CPU masks
Date: Mon, 14 Dec 2026 21:24:48 -0500
Message-ID: <20261215022449.1757605-7-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215022449.1757605-1-ynorov@nvidia.com>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MN2PR05CA0060.namprd05.prod.outlook.com
 (2603:10b6:208:236::29) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a8c20f8a-4327-4d80-0c80-08df5a529fa6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|7416014|376014|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|261021123027099003|261026121527099003|261022105027099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	zC59m89zpFtbtOFk5LicBwPos95c5+/buw412bFz1XDgPYJe7V11/ojMsZM5OrNIew8/2ukGbinMIPUk8TCEi/y2G/bY0qqbBWLN2qQBWUe5LVxebkrCGqmMVRmXIMdeWU3RKc51nyoSBiDzdLo4nLP8Dwv895dajoNgph/o6vSINp9VaLDlzA9GRAs7h3KLw2qsVvf0zNK3RRdCiwR+Rx7seoNgw1baq2THxMD43FIsR4F6lKiC7dRAx+ek+4tBbKBn0SazQ+XB0I8fib/4/AYLiEoQyav8PeFeUft7LrHJsfRgUa0kvUbQKvUoJbsN2NqVIbPxedcC5x6VNLwEB0DzobIc3zvYTqOAp4LgSdo437kYe3K4IsBtGvYd7+FSnSx0C1BYA3oho90T6HO0rc5zttL1DO5zFbr7Dm5l2h+x7g0zXcr2fFz8euT/Eb3O4zXVmpaoujHB3Yy9ViY54xXXJrGwRVFWugFcQS7b8CPkGxaFcAw0UQrD6lnTv7QMJ+l0yKD3WcPkg7Vlf2pWPWa30eMmTbjN+kPLHv0yh5t/LyILPjfIu2zgsscmzoZkX2FuEXPw/2vQLOM7X8fhsw+mSNDjg1XfOXTzSYVkFciq3/0wm7AqyS2yvKKjGRhsly6QtE3Pnse2+VHJUDXRGnhg6szYxI94lotBPI2Y/QI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?uXWrBggRpR1j82+VTJmbq+r6bJ2Qo34ohwauPU4W14Nc/GMqImlCAClyKJij?=
 =?us-ascii?Q?BMwkPW+E/AjyYqVwYZuIv4SPUorC4G3OoUMeV0YoOQ9dk/Tn084wLNH3iFNs?=
 =?us-ascii?Q?Yi/VerykrOYLQZo+W3wVse4g3qDsV7uIxhqDcD6Ab70MQLvfeNSz8r1u3PWJ?=
 =?us-ascii?Q?2EM1W0ELGb7of+mcEWHyWT3m1vwUI5QLlz/N6TqtBA/G2G/eIW0RT6UuK3dF?=
 =?us-ascii?Q?RRK32Birw4uHpnag/pdulJA0f0+6hyoMkDLqrOJlxmkKyHlqRQd0pixlQ1vZ?=
 =?us-ascii?Q?wyaIXh/dGdrMBnL18nG9nOS6y7moNM3MbIqlmlS4sZRqqcMRCXcbAWYP69Pu?=
 =?us-ascii?Q?X4h95w/rktT1cbVgh8yjt+GFacslGmOtokVygGFychqdDBh+H2FN2N5LwQBR?=
 =?us-ascii?Q?AErYkhvfailXQQ7feG/ZLwG/Shlm0JD1D6HHUnrBRU344afZD9bVVphHQcaj?=
 =?us-ascii?Q?H5AKIemiuyQgc99j6Q1wiNLBkoF7s6DhAG2dIUWz5GU7VQC7+kPrqDr3X57w?=
 =?us-ascii?Q?jbZDa6Au1q9rDAsjV9IpXT2H7cbP9PZb2trV6x7AhqvUs+bPxFEcSuvZ89zk?=
 =?us-ascii?Q?qe7lj98PU/j7sxnc2RgloIiIy21UWrbhcGQLLY+AuYcD2K07lGfQ7PG8IfK2?=
 =?us-ascii?Q?3djRS8+BxqNli0hMMRRqOOxEJBCrMF5wD/zHmCNNaPd383CQMHp5mbFI65ll?=
 =?us-ascii?Q?scBSqhCFmNi0Y8UI0nKIHUObhEnNEsT5oKjzS42wsW6/qf+0H6KFrOLBKGfj?=
 =?us-ascii?Q?Mdv5SvV5v5i/+8cKm26gcvGkAfmQw5ewLRtpwOx3Fko728KKGEqiXxTG8OXR?=
 =?us-ascii?Q?fj4a+8TVLYOMLsuTRLwPKd7ALreOHTMZaNT9Rql5ulCmWtPZt1awe5Tjok2T?=
 =?us-ascii?Q?r9HqCSNFsbdcgJojd9He2bNcXpzCzYIHMuZrhoNAMBgOz1zssTeD0/LPvU/0?=
 =?us-ascii?Q?XFesdgxdk9cw8Om1/o3fcz9OLibY4Bc6dDEIXj6H3BTXjvUJF2TnuX3qs9/K?=
 =?us-ascii?Q?/CSu8ESu5K3Jif6QTGZsOFXay29wK+FpH0g3x55IO15HMzXdamd0XsGSubN+?=
 =?us-ascii?Q?At1bUO0h/pvfX48q/6orig1W9AmqVRlcpfLIyD1+vNdlXGB+f0xGhAcpcyPr?=
 =?us-ascii?Q?tAg83cmFeyHuYAbfNPH4tn4CeyQJzr08/MwrwAyLwqDH6JRa3KPWRnuqOBND?=
 =?us-ascii?Q?Oble4Q2h58kwlD8RihkX7CikxAt48ATuHT+yVv0J9JLQWb2sF6qGjppgxQiH?=
 =?us-ascii?Q?sSVPM8y6LVAt2ATUleNS7PtSZ+/C+0PJZdIOBVG8VFY8l2Hd72Lq/i2DTYHX?=
 =?us-ascii?Q?x4Y50l7X84nSOY9iWOmXIuHfSmzTKeZqE8DkDUCbvIOlyoFzNOSIHKrbBxCX?=
 =?us-ascii?Q?jKtYnoauX5uyUMiY1Cq5sClUKkz+ztJRdiMswgFSNfgyOo4dAuK8klkEkXZN?=
 =?us-ascii?Q?/Xj9ynVJsDoyWYerwaX5eNUNeuDhVD716iiQAvxt1x600Uwg1aSMznSWu6Rk?=
 =?us-ascii?Q?v8Nq6I9RwtUzHxor39avKAbMwZ5lm/LB25AHQnG33VOF/TdcYELR5Sbkrd/R?=
 =?us-ascii?Q?p97ihHJEJW5zgsWX7xJByaUjWP6AirEVcVSaAWlWImmsPfX15wIqTcvdEIhz?=
 =?us-ascii?Q?Gw7ESPttfVRiLjOEqp5/gYP0q/Jn8auKQx/Xn8JwVX3pGheP/1hUdAA73W0B?=
 =?us-ascii?Q?sAk106UYCYngwztg45MU5N+e2Ug9auDT58hoEwxJvItZpVXFF80VLFWFCIIx?=
 =?us-ascii?Q?/r9FMAHpW+99CM/1+pUU2Dkpr/CB9PKftcIDldBkbFNmJHzbYxjR?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8c20f8a-4327-4d80-0c80-08df5a529fa6
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:25:02.4024
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H78VggDKMSmtkSmEPd8mTB9F5vONE8+WxExJcncXM129NYXHel6K6chXdqOe5kTTYiLjZt8YLjCt2fZJ71nPMQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9005

CPU hotplug now restores the preferred mask when the last preferred
CPU goes offline, and the governor holds cpus_read_lock() throughout
the sampling loop.

An empty preferred mask or one containing inactive CPUs therefore
indicates a bug. Warn once per detection and restore the preferred
mask to the active mask.

Drop the redundant cpumask_last() bounds check in
decrease_preferred_cpus(). The preceding housekeeping CPU lookup
already guarantees that the preferred mask is nonempty.

Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 drivers/virt/steal_governor.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
index 3d35b242c863..34a91121a2e1 100644
--- a/drivers/virt/steal_governor.c
+++ b/drivers/virt/steal_governor.c
@@ -151,8 +151,6 @@ static void decrease_preferred_cpus(void)
 	/* Always leave first housekeeping core as preferred. */
 	first_hk_core = topology_sibling_cpumask(cpu);
 	cpu = cpumask_last(cpu_preferred_mask);
-	if (cpu >= nr_cpu_ids)
-		return;
 
 	/* Find the last CPU which doesn't belong to that first hk_core. */
 	if (!cpumask_test_cpu(cpu, first_hk_core)) {
@@ -252,11 +250,9 @@ static void steal_governor_loop(struct work_struct *work)
 		decrease_preferred_cpus();
 	else if (steal_ratio <= sg_ctx.low_threshold)
 		increase_preferred_cpus();
-	/*
-	 * else: steal ratio is within bounds. Still do design checks so that
-	 * module restores to active if CPU hotplug breaks those assumptions.
-	 */
-	if (!preferred_cpus_valid()) {
+
+	/* The preferred mask must always be a nonempty subset of active CPUs. */
+	if (WARN_ON(!preferred_cpus_valid())) {
 		reset_preferred_cpumask();
 		return;
 	}
-- 
2.53.0

