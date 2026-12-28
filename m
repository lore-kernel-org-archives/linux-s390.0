Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798496246;
	b=n27n8uhDWgdrPLr+RckpkuFzT4qQcyGSuBNd5Jb9+++v7iwmXNZ08qbSJK6tPmvufAOj
	 +00CLjuafejOeGhFOK4/Y4SSPFGBxPuTL0H6L2U3Rfhc7DdCMXOKkllad71pIVsEnp6lC
	 ncMAeS+4bbI2OAN/1DOip4q4MLM1Z1sKGdT7U4z/rW/4FuDlw22mXJW9lhJY60SqQc9ls
	 MOGQ+RGCIhmY/tJTJBX8r7hjM8iqZK32UKfGPmbX640Z0TAa+dRu0MIVl5S4sQpqN6Gmt
	 T9gJGIRDX6r1ZjITUc6K6ysez3pNyHo8KVXOWUoQU5ocamzwx2ViomMOYu7NsrAm8Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496246;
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
	bh=MayUKjgR7CAh+EXCK8Zm9d99Z4C0YTUS+IhTZlFlHR8=;
	b=sz+lgupamSFYFKvYGvI3eab0OiZkImCdYosyyV7pShUXLatwaow14Sr8euWPU6a69hej
	 R5zKBAKGig5FybfDnF8mf5wvBikOzzqK3050o1s0u4NYNmRg0R1YIPlSIVfP9bYVMxg4M
	 jeBedJQnwcPmmUWVzBJS3+x7e7qAAtCYwogFRMik1MQG9CHCRvQnGIWFu+YMAtwxKufA3
	 fFPYC0vbSX0cRsGqRaxheX7lhI1abaga6DO2zuZghHIjP11sJGdNdVlByR1Ilsp+fUU2a
	 JVXQNqzR6QiPlBm+/QFi1eZKQrPFgeHrkn68zhRB5xX9kItwgtBdVPWs6jqVeu5yLbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IgKz7oRC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.64
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010064.outbound.protection.outlook.com [52.101.61.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F795606A31F;
	Mon, 28 Dec 2026 22:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F795606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IgKz7oRC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eyA5/B0WON35+GlW9juGkqxuOu8iXEhngx9+ZkM00NYZfzOdbAXf/kS5H0hWstuFn9MR1C5r+a4N+z4NaJFJLEoKFrOG6vA+pGxQ5HYtr3aOAJld8hisDvCCvL2FKjD6bOdcAE0u9UAQ+qtddw6qPWhDrcJ/WWQzAGjOe/rjbDviKPXOLQkkdiY7Z/i+YyzyQht2jqeu+2KxVxMs1Vzgae3Rgl6+fBkajDQAeln368awxAs92LtK4QJaxzY5GMOt3WHJpJLS9mX+JERKn77I5Tel2wOVaSBRB43e76VW1C7F9aqEbxjoklizKHB5Ko4b3MaxyfdxiONwL3+TfMnIaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MayUKjgR7CAh+EXCK8Zm9d99Z4C0YTUS+IhTZlFlHR8=;
 b=URbAIUU/nP9Porz8Lb9jtuoaewkZIuPC0Dn6zBBMv9tpa4CQEH2tCieaJNbfL37jDwE+SpW4AJpjbFVq9P4295g+NcGOTb/vEGytjNCVvvH1iAFnAtwvLijGEPsJ5SdWEVQdh5FlJtM7/ztp/qkzdfekgu0IlR/2c854xvUbfSJKaL5Kigkmy3KgKz++4UpuhjLkC0aRbDojHl5Vcm8n0/83hbjUY9CW1QfuMCEwFtEdLSl1GvcsnkKkhb/yMTN8vUI/ufp7/r3dpmkSvOqx4+68ZVCPrwoYGhhQLGmZDUuyYzFgemV3sXtox+oZTi+S0BSG/G13x99k+3Qv9uoShw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MayUKjgR7CAh+EXCK8Zm9d99Z4C0YTUS+IhTZlFlHR8=;
 b=IgKz7oRCbL/MbQlIfigpCpX4t3QGyhKWyNXDoHgJQEQmcxv+iICKunpxpoaQkragkAKfljG+C7mBnwQuUuVr6hP2uOvYa5dyaSr22Zoz1B7eSOZ5eL2JWmbE292EpodhM9zyjSMgEmX8n/HtQ5KwtqrEICBECF5nqTkyyMmqmBZLoivLwEoYarRghaP8g/QP6dVVn/OeLkbaf3VSvoy2jTjAD8xiqkegsXZVz1b+CqhpcIhmfRlIpIbzoglWT1SDBVoAdaQ670upaToslnvvBks8nZ5+AFwX6ngRZ62jBxL8398GdpqiXkVZPs8vtcqk5E57T6KstqyXehce9n1FgQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5)
 by MW4PR12MB5604.namprd12.prod.outlook.com (2603:10b6:303:18d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 28 Dec
 2026 22:16:08 +0000
Received: from BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4]) by BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4%7]) with mapi id 15.21.0755.011; Mon, 28 Dec 2026
 22:16:07 +0000
Date: Mon, 28 Dec 2026 17:16:06 -0500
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
Subject: Re: [PATCH v2 1/6] cpumask: add reset_preferred_cpumask() helper
Message-ID: <azLfpl7G2HcJ2Mvq@yury>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
 <20261215022449.1757605-2-ynorov@nvidia.com>
 <42409ac4-dbf5-4305-9876-274c1533b1f9@linux.ibm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <42409ac4-dbf5-4305-9876-274c1533b1f9@linux.ibm.com>
X-ClientProxiedBy: BL1PR13CA0302.namprd13.prod.outlook.com
 (2603:10b6:208:2c1::7) To BL1PR12MB5705.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5705:EE_|MW4PR12MB5604:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d6600d9-1f85-44ab-ba90-08df65302bbb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|10070799003|1800799024|366016|23010399003|261223233116899003|7416014|5023799004|4143699003|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021123027099003|261026121527099003|261021121427099003|261022115727099003|261022075727099003|261021133027099003|261102123227099003|261026140227099003|261028144727099003|261026130827099003|261022113327099003|261026135527099003|261021130227099003|261022105027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	c+tudGOuFrNTDVxPFFSmWfuGJpEsJla2qoRrHStvyyktbwmn/lfgDHi5XbahtgzYUC9877DtiN5ppVDF4Z7lfxs6ANwV6ZLtg90SjqIwaYyq+mpo3uW6HmT2b2mInhs2vOVUvYEZSriYb3fjoE1K85lsalfDqQ1eWGqpBKXMokLXsDrkZgCAAYbPuxrwfxcok7q+lP4OOV3aZ4PDBr+GfyZlEjYz4JSyiMLdenqq3IwbXyl05F0Hx505sC3f9HGxh4poymdbDO810To/jSlfSnDHW4BuKAaDlJyZKTfoqb5/tSAcSuJ+3XwugkFi6iJWbAZt+veUfwH1i01uQXPNKylJAuMP2WiOlBVk+NKY3gagQ3hEvA8Ja9sWIC4umSshQmmLHbtbI5u1fSVz3kEfm48UGMHZfMN3zDzCtSn5qifSqKZeB39D3pTCkJQxOIr58g2bmJsHjuJMW46X+Y1o4InCSkz+2JhwCkUcEebiMvv5BlyhGJlq0vj+JoYl9NZWs4DKtzrr/JCaq+g+Hn2sWF+DuoPCY8/AzJ+MBDhNfgDGdweaPJRxHmGWmNzzYJwxpjB0m3rTqtdcAvTYPrvPM3JLOjyZG1FzoYxyOIDIj70ViwhCGCAR4uJkXl3C3vrkBOtYv0igDNMQ3Zqgiqw1l2qvWYNLYGIWqY6p1rKld7E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5705.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(261223233116899003)(7416014)(5023799004)(4143699003)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022115727099003)(261022075727099003)(261021133027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026130827099003)(261022113327099003)(261026135527099003)(261021130227099003)(261022105027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SdUCh0yBm22TIgOrmK/EZ+44RHMkPs6eb0qKBpd2wspIVAjn9hwjRx+vZ1EJ?=
 =?us-ascii?Q?+HfBubg9EcBNBsRizSb4TWI8nKlsK11wAy9k6nU7z01ehczFRtiq1j2AZeut?=
 =?us-ascii?Q?FdwfAyPDiZGsU0QWPhLMIy9UWzCDi5Ym5InrXIJ60vI60vHG6WXyxA+uFBdb?=
 =?us-ascii?Q?G83034mn5xriFze/l2B0Lgy3vpLyqLs5OYtMqyQ+6kVmy1Vllmz++rvN8/7z?=
 =?us-ascii?Q?rFEFWvDUnCw+LwasiP/vpLELpdDGFe3TmAGMG+pwyi4syfFcImfS4LdXd46X?=
 =?us-ascii?Q?dn6OEWlZM1LhVa3HW/a2h3ESgbirvNpNe4psdZcpV5upcdBT7A3S3a78WdyZ?=
 =?us-ascii?Q?2fhuaLTY7bQEd7r9RinA1+18H0I0FdCr6b5lW4d6xJOoWhzCW8DgAFpAxoXM?=
 =?us-ascii?Q?vAaeYnwZjCwhy3q7FsIsqctlLnLsIj6VjiPl5kOfVwtwLAg2QycuxJTuKmTY?=
 =?us-ascii?Q?TzzSMloHxpxs8t8JUgEYk6GlOfqJI5s9/l1IjDHeKczpOKFfJjJACtl572Tw?=
 =?us-ascii?Q?ZF/rU+KOSjO5G1CC5R1DARMb0v6hwoPmTZnZdt8pSVKJ33Xvmus+yZmql9SL?=
 =?us-ascii?Q?jRQ7/DqMSHZzRNzZ5Qxnqd7RpsRI4avJOMm0i8il5Bs2M6xtXM0XgWG9v9xa?=
 =?us-ascii?Q?VRRFM8ygRoTMSgY6M+dIGHA0BSUZJ2AcE/8vd0dWB2/ZHaCONctTlePCKZHi?=
 =?us-ascii?Q?TezKOfLFMnh/Vp7tSse9wCzRxk2HxQYjmWBNUYISJ2kuoLSGAMCT/To7YQkR?=
 =?us-ascii?Q?UQyMTSI0JqKIysGnPxwxrBtI06KqgFiEHoppPv6mVZq4iCa7Cd1lFSRicjXD?=
 =?us-ascii?Q?eExlLtJUvO2BaBZOP/jzJuk55IRB3JBpIxrAhhEr8Qw01aDdbOCx2QWQJ+l0?=
 =?us-ascii?Q?83avDbXx86xBLXN6Vuu7rDRs2jOjARfBycE/KxlLNe6dtqMGWm7tI36HBIA/?=
 =?us-ascii?Q?QaJnDCE+MVlhWle9lh3mOlTcurMHdh23XI+aemJOCbm7IrtIdYF+cJ/5frFj?=
 =?us-ascii?Q?cNjA7g25gU99u+CXpvKGDf2c6QsZwBPaHo/bskWZo7+Nbscz/HqmauJgmiJ1?=
 =?us-ascii?Q?EEZLXtQow5fpRlgyBN9dd7jPxcwwV+/0W4EOU3lCWbRMWrJ3CCKkmWRlvzGM?=
 =?us-ascii?Q?u6sMRBAAklAGyX1PiSOtRIgNuJe8VdzD+V0w63GbOLcY7Lh99Ah11e0ctQIZ?=
 =?us-ascii?Q?gFRvr+DTGZBsQ7XJ4VY4NcYIrYbgmH+Fsw9MSx3DQc/pCJ76GnRhCBYy5uN+?=
 =?us-ascii?Q?qB+RKjv7i++D72ZJET4FzWTL+xuuibwCkvWTuw4FgBdqHJeodFoyZIqkyXth?=
 =?us-ascii?Q?044yOeiLM6TBXJQcYt1wRfk5LQW5G0dpkB5fqdI3JxmVYQCquewY3EapQABv?=
 =?us-ascii?Q?q44oqV3Iww+zx02+ttnLCJNSuxK0uqvX3uW4vVQESHXGxmWJ1BlCYPim5XB1?=
 =?us-ascii?Q?IZ4ENE7D3YW93ApEka+eUputlAJSrDzv2c3jTniKVmZPz2kOPeljodph5NaM?=
 =?us-ascii?Q?zRUTEqLu5u/OhucX6P6/yr3dayIA5XP0urEZxtJZ8c+lBCfczfq1ZZDfDTJE?=
 =?us-ascii?Q?TNqYVirzwjcTefX498n3RFqrClYMxk9Jdge9TZJB1ak3ryxTztw958DL6yeJ?=
 =?us-ascii?Q?mUWLrDjhwAswIu/q3EIdaPGHttdHPrMBjUGprqlKewCMKqcRT7MyobaWFutJ?=
 =?us-ascii?Q?wbdqlKzoIBjCe4qT0C+K/HX0XW3Pttf0Y4qQkaCKkW6TTWE7osHafGC5Hwak?=
 =?us-ascii?Q?eUx1BK02fs1TSZ3CKuoNFajkmMhNvbwglwoAw/fiYwWYH4Bj20f5?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d6600d9-1f85-44ab-ba90-08df65302bbb
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 22:16:07.7786
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Nx+dK+/MBNT2iunwu9McBJD+fI5gnypMQUEEbsHC+O+/puawvUlZVeTIUOmWUJWqfzwrmcZPX1c6siC7xOiF7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5604

Thanks for the thorough review. I'll reply inline, and send v3
shortly.

On Mon, Dec 28, 2026 at 09:35:42AM +0100, Mete Durlu wrote:
> On 15/12/2026 03:24, Yury Norov wrote:
> > The scheduler needs to restore the preferred CPU mask when CPU hotplug
> > removes the last preferred CPU. Move the steal governor's reset helper
> > into cpumask.h so the scheduler can use it in the following patch.
> > 
> > Rename it to reset_preferred_cpumask() and copy cpu_active_mask directly
> > to restore all active CPUs as preferred.
> > 
> > Signed-off-by: Yury Norov <ynorov@nvidia.com>
> > ---
> >   drivers/virt/steal_governor.c | 16 +++++-----------
> >   include/linux/cpumask.h       | 13 +++++++++++++
> >   2 files changed, 18 insertions(+), 11 deletions(-)
> > 
> > diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
> > index 81e5089ba824..99bebd3dee8c 100644
> > --- a/drivers/virt/steal_governor.c
> > +++ b/drivers/virt/steal_governor.c
> > @@ -50,15 +50,6 @@ static struct steal_governor sg_ctx = {
> >   	.low_threshold	=	200,	/* 2% */
> >   };
> > -static void restore_preferred_to_active(void)
> > -{
> > -	int cpu;
> > -
> > -	guard(cpus_read_lock)();
> > -	for_each_cpu(cpu, cpu_active_mask)
> > -		set_cpu_preferred(cpu, true);
> > -}
> > -
> >   static int param_set_interval_ms(const char *val, const struct kernel_param *kp)
> >   {
> >   	unsigned int interval;
> > @@ -252,7 +243,9 @@ static void steal_governor_loop(struct work_struct *work)
> >   	 * module restores to active if CPU hotplug breaks those assumptions.
> >   	 */
> >   	if (!preferred_cpus_valid()) {
> > -		restore_preferred_to_active();
> > +		guard(cpus_read_lock)();
> > +
> ^
> Stray new line here and you remove it with patch 3.
> 
> > +		reset_preferred_cpumask();
> >   		return;
> >   	}
> > @@ -288,7 +281,8 @@ static int __init steal_governor_init(void)
> >   static void __exit steal_governor_exit(void)
> >   {
> >   	disable_delayed_work_sync(&sg_ctx.work);
> > -	restore_preferred_to_active();
> > +	guard(cpus_read_lock)();
> > +	reset_preferred_cpumask();
> >   	pr_info("disabled\n");
> >   }
> > diff --git a/include/linux/cpumask.h b/include/linux/cpumask.h
> > index bf89bb3f30f6..b13d099474bc 100644
> > --- a/include/linux/cpumask.h
> > +++ b/include/linux/cpumask.h
> > @@ -1195,6 +1195,19 @@ void init_cpu_possible(const struct cpumask *src);
> >   #define set_cpu_preferred(cpu, preferred) do { } while (0)
> >   #endif
> > +/**
> > + * reset_preferred_cpumask - reset preferred CPUs to the active mask.
> > + *
> > + * Callers must serialize against CPU hotplug and other preferred cpumask
> > + * writers.
> > + */
> > +static inline void reset_preferred_cpumask(void)
> > +{
> > +#ifdef CONFIG_PREFERRED_CPU
> > +	cpumask_copy(&__cpu_preferred_mask, cpu_active_mask);
> > +#endif
> > +}
> > +
> I agree with Shrikanth here, maybe it is better to keep it as
> a loop.

The problem with the original 
       for_each_cpu(cpu, cpu_active_mask)
           set_cpu_preferred(cpu, true);

is that set_cpu_preferred() is an atomic operation; and a sequence of
atomics is not atomic in whole. So, non-atomic cpumask_copy is faster
and doesn't bring the above concern.

The reset_preferred_cpumask() explicitly requires protection, thus
a series of atomic writes is useless and trashes the interconnect for
nothing.
 
> Would it make sense to merge patch 1 and 2? Patch 2 has a "Fixes"
> tag, but it is not possible to directly pick it and have a compiling
> tree as patch 2 depends on patch 1. Just a thought for backports and
> such.

OK, I can merge 1 and 2
