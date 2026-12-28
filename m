Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798498455;
	b=16bRHkuTYAcY1wnFAM4W67nQ9P9hOLd6vFpbCfg7yzisSPKmuNyGywdU9yMFI9z2vJjX
	 QyNmiunwm5OtpCXhqBELyC3Sqcg7kbg7AJVVWRtgqySRi1Msn0igcI+2NQEjMQ3oB9cKi
	 lylsSiS5YwNOHsiv9iMbX0WR1RBV/fMnJYSrVW8K0ENECJYVEy+zd9hbykILb1o0gGGq1
	 XxWHKqIgkuGX2OXHVbX4o4s1NLcD6H1MnCoGjgR4TpKAfoN17C3OM9iZP07LxMSwFfmBd
	 cXe4KpFYmBFiavifAD6emfl9Khfzy74kRgIz1ZgLnaeWXYMiVjez8mxwm2DwoqhHgrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498455;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=ZXva6vahXIVzLj34gkaqLtsJqLlUyvKzUpOEbjt/Y7g=;
	b=K7ozDMG+WgkaN0G00oEQ9vqWhUjIkWqSOPRNsyJBsv4ufs1Ehgnyd0b+EuFHXFI1d06P
	 RZG84OvUH+mKnkWIvlXert5h9qZyy2vOKi9sU/a55QYlClWWp1OMf/EUxsLhpDRjE5Nz3
	 eS3gUbklPydxaK1nDBH7k+Y1mvff/GAmpyRq79UENycxpN3KYCo2ub9ovyaO5DCbwlG/O
	 8MALFxFPXoCNnMuYb8of4B2148NU0n4+p7tPxuTmGip7c3SBPmMSirMrUc9OefYYEFfZu
	 Dk84R6R1YIh2cToEcCyg7Hu+8bW3RRV/qjr2jfLmsj3ANdXilaYHAWo2dbIOvNm80oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="W/ywL6Es";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.18
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010018.outbound.protection.outlook.com [52.101.61.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD24F606A31F;
	Mon, 28 Dec 2026 22:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD24F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W/ywL6Es
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qHKDO5jYITyYPF4CshmtUe+VqLZcZFefjDyqkAXfHjcaIGQ6vUrSiGHPKClCmKMeKV8xUEZhplrQpwWpM9y9wrXLtVdrhv6U2QbNxfhCPS43f0Ck59WZlZejPYg4QTWFiV0A9iHg8VN96BC4tqCfc1xP6pNIofiFOdJst/Z6rqXRdLbXUiF8JI0pyiY8h6btbKFfP3Rxs6kLvKTtS0JZjBeHIdBRUsn5BLjE+n75XXiq+QEwFf8NWoc8JFgypqlzIT7VN4CLMdV/psLxuu4LB+zUWmlx+bkpgIeQ/FC15GdURHX8XY3lxUbtsgGa6ffv9QDF172XuipWjgAUyNOKhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZXva6vahXIVzLj34gkaqLtsJqLlUyvKzUpOEbjt/Y7g=;
 b=djuHWWSBxTLezeQeyp4XohH74zFC5vzcwI7SKl3Tunk7T8wOhot0wjZnBAd8b55oLn2eJGzQUN4gdiW6bPWAKxZjX8Ag1iBpUzDjtSkAeGZ3qFutN5u+t7JCam4ICS82t5ivfU6z8yAvMisKQnQa82cEmAdmFzSL84RWETypSvf7DH7DSf4HBxQX+rQp5xfQ9jbXqizGZ04JmjSNyhDZH2r3kb5pqJ1JiY7Ey+riEM38YXFI4I11JBCmtX2H2EiKk9k/JUpUUHruDNrMKawj7o9Mll0bexeh+E5WyUoOqHrJnG1k4I9iT/Hsr131d5rZL0jsUlNH7ZLRifdKHJlb0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZXva6vahXIVzLj34gkaqLtsJqLlUyvKzUpOEbjt/Y7g=;
 b=W/ywL6EsJwQtJBSR5Sc9M9Gp5YNg7JnTxCZDlmRrZcLdHb+i5boCDH6NYLhqcBDUWTTf6s1yJhYC69FksdwEWqMGQJGHK+Xz/qrQUOwc9z9qjyMAX3j8Jfrb7Q4xPiRbYibVE8RAyA39BsB5/ucdnZ5wKAjFlOhLJYtWhFCpjzDYccLjLa+kn5eOJlJPC0ySWTlMT9BCfo0AGi++DMjkmjsZiDMZnhsaHMGsPgCIFoKCadkJxwiNtotqM7egbcg21LN1iM5S2pg6vuwrs7OJh+vMC1WNQqsiK7ybz7VCQEE35qYq+nbOU9ZMKerrfxMZObUswLkOd1o9i27xyHiimQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5)
 by DM4PR12MB6181.namprd12.prod.outlook.com (2603:10b6:8:a9::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 22:54:04 +0000
Received: from BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4]) by BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4%7]) with mapi id 15.21.0755.011; Mon, 28 Dec 2026
 22:54:04 +0000
Date: Mon, 28 Dec 2026 17:54:02 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Mete Durlu <meted@linux.ibm.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Yury Norov <yury.norov@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrea Righi <arighi@nvidia.com>, Ben Segall <bsegall@google.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Ilya Leoshkevich <iii@linux.ibm.com>,
	Johan Hovold <johan@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
	Mel Gorman <mgorman@suse.de>, Randy Dunlap <rdunlap@infradead.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sven Schnelle <svens@linux.ibm.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vasily Gorbik <gor@linux.ibm.com>, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, driver-core@lists.linux.dev,
	linux-s390@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] virt: steal_governor: restart sampling
 immediately after CPU hotplug
Message-ID: <azLoigtCtgwjG1Zv@yury>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
 <20261215022449.1757605-6-ynorov@nvidia.com>
 <742cee57-2622-4ea8-9f89-d034bef238b0@linux.ibm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <742cee57-2622-4ea8-9f89-d034bef238b0@linux.ibm.com>
X-ClientProxiedBy: IA4P221CA0005.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:208:559::10) To BL1PR12MB5705.namprd12.prod.outlook.com
 (2603:10b6:208:384::5)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5705:EE_|DM4PR12MB6181:EE_
X-MS-Office365-Filtering-Correlation-Id: b2f92c75-7342-4c3f-18e7-08df65357890
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|10070799003|376014|7416014|366016|23010399003|1800799024|11063799006|4143699003|56012099006|261009223027099003|6133799003|18002099003|22082099003|261026130827099003|261026135527099003|261026121527099003|261026140227099003|261102123227099003|261022115727099003|261021130227099003|261028144727099003|261021135927099003|261021133027099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Rl8G6MVTlye+opNenKtv8oqjzbfENhEz4hj/775+QR5j5TbtG8uCnfbcLSVOX92stou/7qq5V+VjzuYZ3Y58XSJCErpX8YyDoH4GpDbGO36Uz+BT2E9o+5vZhch46nf7aBKkGJ45rB3wEAKj2QWoTtPSbtLG45BFwVTcMQn1Zg7hjVttXApb7CskgpVLD/uayUtGxEDUtAsYDYVF0o2j9VT8HJVsyF0ex7lj7qv1zQUuNYjiCH3sp/GO0+NEK2GfgHpk0x52po/H7icvPnGmuLE2Acpb1cWCjNwVylNdsNllOTkcOhdKzaoPrIsZBItj5Nb8oHU1rnqpGCj3FRFwCXH0iPt5RJHmiFgBMV920YgLlLu3cgMek93UJuOWKELOz5JcYd3+YM1B8H8JR+mNrhOdxrUpQwVWmeHAMe9L1T39b7tWxztllXZl34tD2SkoAj5e7iNaS4TOpGfk6pd5zuaj6h4E6QikzrCwQGT7Hdn6wm7C/Wp9GQ+yO75knBRvJZEyLqI1iiAHkhpwQvRVykl+2vb5NWLeJqwM+YAlbrFQEuYddXhF9XtH64Iffbkxv9V0osttxBoxlPdS33daffV6Mcz4M2HNWc6MkeJZKVN8pr4EKCdcdjWr8RA1te+ZmG5oxrInnc5zje8cu6x2xnwV9fCkEWf3ClYRu06dS+w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5705.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(10070799003)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261026130827099003)(261026135527099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022115727099003)(261021130227099003)(261028144727099003)(261021135927099003)(261021133027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022113327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pnu+afMDGNi/R9WbYWOY3vxLUqbCymtCFm7UouAjVpNfY0UlEKjX42XQanXQ?=
 =?us-ascii?Q?NUTKVatxmgk+JKiAegEPE9q5Qy48mWNgcRr26DbjUuya1xOXz+gsaWJqI/Jh?=
 =?us-ascii?Q?LiMsm379mR933Wl62i0V5X++hBfXVwnqOsaJx9WABjxNMjGcR8T0an5+Yov3?=
 =?us-ascii?Q?HdurzZ7fgdI62A8lUoKeh/Aka7pcfOdt4Xp0L6JPsNiyXHxiENkOMB8KxnaC?=
 =?us-ascii?Q?HU5H7e7HFTuHt7Z0X9NuhXuqPkjyRvgYOd9KwYyZuXPyd/wzwg0v8JNOEiJd?=
 =?us-ascii?Q?wS6wiqD1CnqthQiDTKWQm5DpWundA3IaKbSg8ddFDTs/AqJBR3HisTti9Gn/?=
 =?us-ascii?Q?MazFlfwMm1LDzTKlLhSOovm83kGYR9PJH8NXzn4DQfzObeqztakc0KKoj7nL?=
 =?us-ascii?Q?fZndQ1ohbRldExVmgzffPqmmiDJn+z0P3o1iPl/0Xnx3SRdsC8GS68oxDjnh?=
 =?us-ascii?Q?POPCn+NbconbZMX7IvxivNpJRFT/BZvAXZGypvAASL9IvKZym5Rnkx6LWiWH?=
 =?us-ascii?Q?PQ93IGP4Rbp/7R5z2xzH83Va4Zze5Chs5S5I9k/qBxab+KRKi1Bw5JJLu1iB?=
 =?us-ascii?Q?CRXQeJ4OfliJ0geBhTS+Z65ZpkBOgs4DMfBY5/z0S+P8VcnWGpaX6wHFEP0N?=
 =?us-ascii?Q?rQHxqo22V4O5PRKgAvUC4GpEcHkvMm3TkUrECiYX/ynhYOFe1UVM+91prcVO?=
 =?us-ascii?Q?K/LTlI4LHvYWArj8AOdj3VfANE4HeiFuqx20QfBhJcmY3gw/tDu7aeaWWUu0?=
 =?us-ascii?Q?Ip7KoiEAp1QD6W/+5NfAK11SUJ4bYIQUt/e0UxoNRGieYw0jgnX6fnMsX9wj?=
 =?us-ascii?Q?Mu2dA1/KFmHYwdWqzvw3BXC/Tr90wFoE0csobTXDZOZRBF2kbuk09N+Fqsum?=
 =?us-ascii?Q?twxHA39R2Rqbf3Bmo1baRIAN0Q1ZwL+XZl2OEvIZMsNJJMIMsZrGmTxA+1DN?=
 =?us-ascii?Q?M1so6VJG2HXL9dp+oiI9xm3f+HgkmfOab9iOihhxZwlgSgzxFNv26PDJrPF5?=
 =?us-ascii?Q?7zMboJSbr7qbIQwvRvzzasVhBOZxqdWOi+LRCiVcCqaYXTbNwzaKCC9DPjgu?=
 =?us-ascii?Q?hU1y49LB1rAa13PpYC5xAu73w6Gx5sMc4E8TUWjSOqgF8XThqqjoB4pPB5j3?=
 =?us-ascii?Q?Xav67o09tBz3Ylkco5VTINzadKp0GJeqb71N0zTfJbQvwGuNhvlQsAZ449a4?=
 =?us-ascii?Q?zaVLcCN1B4NXwb0Wbq9epXnH0Fi+46pNOKVXXPpOf5gTLemCkEaA2zGeAUTK?=
 =?us-ascii?Q?eIQSvZDIhN3kjxXFM0ODLC5gua+zvfhJhHX8vgaFStZ4di4Xd7Aqz1e2MjVZ?=
 =?us-ascii?Q?T4hNkmyxz3j6ArDHCrLG1UGr4uYI2TolPz4DGaF9uEli+J+gL9WGgNgjzM0h?=
 =?us-ascii?Q?kphuTZLgOfHNLjs1m0+8jB2zloX9sEIhiPEx2wvuUgVaimbU5GY1yRyzfv0p?=
 =?us-ascii?Q?NLBeehEIrUlggU6a+pg4HQmrRueL8QDgd8acwNP3Gj49w7Q6tqA0SQ7EJyA6?=
 =?us-ascii?Q?d3/7rBTcDD/H51493honUGI/MCEN2srtc+9AM9ZDYNqhjtIQFJYKUowmLgn8?=
 =?us-ascii?Q?p9Ub3gDrw15QnD6BkH1iAgWVOMf8tmWTsJ1mK3oA9djoCKgYwh4O/pr5cbCC?=
 =?us-ascii?Q?aOZaNxAu0dzIKIB2SwsZU0uV2gUtjnp4w8wo9pUbyPAm/4hcjZjRvmom21gG?=
 =?us-ascii?Q?H7y0k4c6yZ8E117JNn8JbMSOHBQUZZBi2aLV9tUFXgI9xWOE4p9uY+QDVO38?=
 =?us-ascii?Q?G8Y2a5R9qLYGyPArN6lO7LEf6C+hJi5DDHsnOUu/HtYn0VqBjqin?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2f92c75-7342-4c3f-18e7-08df65357890
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 22:54:04.1440
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wmktZ6ODVzh088LBrMiHUML5xopubNJalfWCgW8hPZUIhUDMMhso4CRlykMDLDSmBxV6jrHqaqW7U9QB+7S/KA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6181

On Mon, Dec 28, 2026 at 10:25:00AM +0100, Mete Durlu wrote:
> On 15/12/2026 03:24, Yury Norov wrote:
> > CPU hotplug between samples can distort the calculated steal ratio because
> > the governor divides accumulated steal time by the current active CPU
> > count, even when that count changed during the sampling interval.
> > 
> > Checking num_active_cpus() doesn't account for cases where CPUs go online
> > and offline such that the total number of active CPUs doesn't change. So,
> > implement the sampling restart on hotplug event.
> > 
> > Drop "stopping" from the error messages. The worker returns without
> > requeueing itself, but a later CPU hotplug event can queue it again
> > and restart sampling.
> > 
> > On my VM with four or eight vCPUs, steal normally hovers around 3%.
> > Offlining half the vCPUs repeatedly triggered the governor.
> > 
> > For example, assume a constant 3% steal rate on each CPU, with four active
> > CPUs for 900ms followed by two active CPUs for 100ms. The accumulated
> > steal time is:
> > 
> >      4 * 900ms * 3% + 2 * 100ms * 3% = 108ms + 6ms = 114ms
> > 
> > The elapsed time is 1000ms. Using the final count of two active CPUs, the
> > governor calculates:
> > 
> >      114ms / (2 * 1000ms) = 5.7%
> > 
> > This exceeds the default 5% high threshold, even though the actual steal
> > rate stayed at 3%. Using the CPU counts over the whole interval gives:
> > 
> >      114ms / (4 * 900ms + 2 * 100ms) = 3%
> > 
> > To reproduce this, pin four busy vCPUs of a QEMU/KVM guest to separate
> > host CPUs and run a competing task on each host CPU for 3.4ms every
> > 100ms. Offline two vCPUs about 850ms into a one-second sampling
> > interval.
> > 
> > The following table shows the steal ratio calculated by the original
> > governor (Current), the ratio weighted by the time each CPU was active
> > (True), and the first complete sample after hotplug with the fix applied:
> > 
> > 	Current   True   This fix
> >    1.	   5.98   3.24       3.42
> >    2.	   6.01   3.32       3.52
> >    3.	   6.40   3.46       3.31
> >    4.	   6.11   3.35       3.27
> >    5.	   6.34   3.43       3.42
> > 
> > The original governor dropped one of the two remaining preferred CPUs
> > in all five runs. With the fix applied, both remained preferred.
> > 
> > Fixes: 27d47ebce4d6 ("virt/steal_governor: Implement steal_governor policy loop")
> > Signed-off-by: Yury Norov <ynorov@nvidia.com>
> > ---
> >   drivers/virt/steal_governor.c | 41 ++++++++++++++++++++++++++++++-----
> >   1 file changed, 36 insertions(+), 5 deletions(-)
> > 
> > diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
> > index 311bd1ea0f20..3d35b242c863 100644
> > --- a/drivers/virt/steal_governor.c
> > +++ b/drivers/virt/steal_governor.c
> > @@ -14,6 +14,7 @@
> >   #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> >   #include <linux/cleanup.h>
> > +#include <linux/cpuhotplug.h>
> >   #include <linux/cpuhplock.h>
> >   #include <linux/cpumask.h>
> >   #include <linux/init.h>
> > @@ -41,6 +42,8 @@ struct steal_governor {
> >   	unsigned long		delay;
> >   	unsigned int		high_threshold;
> >   	unsigned int		low_threshold;
> > +	int			hp_state;
> > +	bool			sample_invalidated;
> >   	struct delayed_work	work;
> >   };
> > @@ -196,12 +199,12 @@ static bool preferred_cpus_valid(void)
> >   	lockdep_assert_cpus_held();
> >   	if (cpumask_empty(cpu_preferred_mask)) {
> > -		pr_err("empty preferred mask. stopping\n");
> > +		pr_err("empty preferred mask\n");
> >   		return false;
> >   	}
> >   	if (!cpumask_subset(cpu_preferred_mask, cpu_active_mask)) {
> > -		pr_err("preferred: %*pbl is not subset of active: %*pbl, stopping\n",
> > +		pr_err("preferred: %*pbl is not a subset of active: %*pbl\n",
> >   		       cpumask_pr_args(cpu_preferred_mask),
> >   		       cpumask_pr_args(cpu_active_mask));
> >   		return false;
> > @@ -210,6 +213,13 @@ static bool preferred_cpus_valid(void)
> >   	return true;
> >   }
> > +static int hotplug_callback(unsigned int cpu)
> ^
> 
> Would it make sense to use a more descriptive and unique
> name for the hotplug callback?
> Something with "steal_governor_" prefix maybe?

Static functions don't pollute symbol tables. But if you insist, I
don't mind.

> > +{
> > +	sg_ctx.sample_invalidated = true;
> > +	mod_delayed_work(system_percpu_wq, &sg_ctx.work, 0);
> > +	return 0;
> > +}
> > +
> >   static void steal_governor_loop(struct work_struct *work)
> >   {
> >   	u64 curr_steal, delta_steal, delta_ns, steal_ratio;
> > @@ -225,6 +235,11 @@ static void steal_governor_loop(struct work_struct *work)
> >   	sg_ctx.steal = curr_steal;
> >   	sg_ctx.time = now;
> > +	if (sg_ctx.sample_invalidated) {
> > +		sg_ctx.sample_invalidated = false;
> > +		goto requeue_work;
> > +	}
> > +
> >   	/*
> >   	 * steal_ratio = (delta_steal * 100*100)/(delta_ns * num_cpus())
> >   	 * To avoid possible overflow, divide the denominator early.
> > @@ -246,11 +261,14 @@ static void steal_governor_loop(struct work_struct *work)
> >   		return;
> >   	}
> > -	schedule_delayed_work(&sg_ctx.work, sg_ctx.delay);
> > +requeue_work:
> > +	mod_delayed_work(system_percpu_wq, &sg_ctx.work, sg_ctx.delay);
> >   }
> >   static int __init steal_governor_init(void)
> >   {
> > +	int ret;
> > +
> >   #ifdef CONFIG_XEN
> >   	if (xen_initial_domain()) {
> >   		pr_err("Cannot load in Xen Dom0 (Host OS). Driver is for guests only.\n");
> > @@ -265,8 +283,20 @@ static int __init steal_governor_init(void)
> >   	}
> >   	INIT_DELAYED_WORK(&sg_ctx.work, steal_governor_loop);
> > -	sg_ctx.steal = get_system_steal_time();
> > -	sg_ctx.time = ktime_get();
> > +	/* Lock to prevent unobserved hotplug event during setup. */
> > +	scoped_guard(cpus_read_lock) {
> > +		sg_ctx.steal = get_system_steal_time();
> > +		sg_ctx.time = ktime_get();
> > +		sg_ctx.sample_invalidated = false;
> > +		ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
> > +							 "virt/steal_governor:online",
> > +							 hotplug_callback,
> > +							 hotplug_callback);
> 
> ^
> checkpatch.pl warns for alignment with parentheses here.
> 
> With or without addressing the comments above,
> 
> Reviewed-by: Mete Durlu <meted@linux.ibm.com>
