Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301504;
	b=X/6pF9GVEYwO8D2NVVxBs9G7N1H01+1oOKnSJpPC/GI1XJ5ArwF3gMO/WHTBum4AP2if
	 qMYu3LO4mhvRmvgEWE8uxfw/Ewwc0P+8NkYZcrgiSZ0Fc4TebFAX1hYS1qyisj0DYiQ4s
	 ROsvg4VPdaT4oCW4GEnQL0/w1kVTmitoqypXkL9oImA9PQRm4mzALY8/M0ES9yMfWDo+m
	 S8+FUhKxm7yEoN+UF2YpwKNUiQ8wc5AnUDR9n4VTvvYHmM6/FQsWnFEhf8Em6vgCsycMa
	 9Xn6BhSi/P3evwDKKvKBYAjhiYsUyL25Fk9/kTekDMVagCwn7h82o21v4iChfxx4MvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301504;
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
	bh=A6uJcYi2Ynam9Wccena+GVGVEpHP+VNwJ/QrUfM2YJE=;
	b=IDS0tZ+NSgRbA9T8KoXR9ViLXI5nq6v4rN7Ma23JoCxzFM+qdLjZxd0Ht5lqkD6DOYUo
	 03hq0rwFOeXC4yGjjtr9ebuF1U8oCf1LqqHtoFWi8owv41E1aJHVneyE4e0yRvjFB1+Uj
	 Az4XW7mdujkGuSgy/72esKJoKrd3RaG1Pd4iXZuwLuimIAQZ/0plk55HMgiIB5qJeaxYA
	 UmuzqwKaFu3SwUO7B97BhhBewYvxvfut6vftMRWdRFeAogSjO/7d/3nuqbrFZMTByD55A
	 6tZhP490zAzqJ3qyVVaiNHUsZvjOoI3wGmpEXXGaCtaSreC9hrqQ/7hfky2MaoVzDig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fcm7uZXA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012036.outbound.protection.outlook.com [40.107.209.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885E9606A33F;
	Tue, 15 Dec 2026 02:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 885E9606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fcm7uZXA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=skoVX77G6HiyWvaserMPFPmBRcX/P4Zl3N+CZDHMQzwCEMz/jghOsaDlBaj15vnWCeW/tUOtEAviXtsTW67sLSZaXjyZk/YEP01sqtnqJy0S3Lm2nRbtNkc+fHt0h7RlT6QRJOWzc8sKIQfkjc3aAmQ6hglitIodeg3qCrAP4Lh2dsnZuLPjZktkOW94emxJ9Z+sdBO0IzXI78Zj0CVkA+VZ5EyILTDh9xyLXXhnIyi8v3XdewRe+qq84ktNQHl8XEpYC3DIgrbXtpkht8DN/h/pSS8JqY78XiJilRvPMqG9gE7sa3Piux0c9hBtgtuflUEnmagMVGBZ3eD+6zcN6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A6uJcYi2Ynam9Wccena+GVGVEpHP+VNwJ/QrUfM2YJE=;
 b=anTWaMSlpYtL3t5yjp2EHvX0w3NPMsWW9g/S/qDNhYzQgeV/G8lDCMQVAtcRWE186kKwb/Rb/cl/FqCr2AVcf6NIi9JqV44kZ0HZ2V//08ugMKiexiDrNRPXWoHZ8TLToun1JI4cAHOAC8iZKCI9DLn+Ob7eSnPQb3u/lfNAcBWV8WMUfj1YeLxyMzWvJN6MKd9xUzvSk3VndSvYwXN7FeH8u1Gzd/SFQmkRCAKl5QE3LV7mpcZt6CC2WLvxvhwP1FMMmogb2T0aXrnWX55QykRtmp1BPniSw3SM5HpApb5UcU9YWDLwa1VqfQjoSkGqnNO+lkLoivwnksKG+Z0oNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A6uJcYi2Ynam9Wccena+GVGVEpHP+VNwJ/QrUfM2YJE=;
 b=fcm7uZXAoutaRlgP+tubgataqJPlXLh/jg2mIVUn7tBaCUIh8WtvokVedwLjuZRzT8G3mMkBlSAjLeMMCmnsBt2jCIg2pDWwUFGwbJMSyd4GfnQjz/5bOA8NzRIL5rX+TZz8AC9qE0SFqFESLw/6C2hR3rpEpnaw56ufynnDb7zQzMBZHxiGBcVHZb8yHFvu/FPn1jNO85hm+Ipqh0rR2pqkvWFJg4n2ZBgm/LNtJUTFOX/0ROAOJXLUgCcmiUti9wtp7YjqnbI5cHTa+RHW8WKCJjjrvRvcn0JLe+U7QzLvyM8NwCcf1EWe1aC/s+RP54KA3C/tj6n4sTd4rUl7eA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ2PR12MB9005.namprd12.prod.outlook.com (2603:10b6:a03:53d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 02:24:56 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:24:56 +0000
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
Subject: [PATCH v2 3/6] virt: steal_governor: serialize sampling against CPU hotplug
Date: Mon, 14 Dec 2026 21:24:45 -0500
Message-ID: <20261215022449.1757605-4-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215022449.1757605-1-ynorov@nvidia.com>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN3PR12CA0017.namprd12.prod.outlook.com
 (2603:10b6:408:2af::25) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 04b2abf3-ef44-4e17-6ce2-08df5a529c46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|7416014|376014|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	vdBJu7S+LIqg69CFkQL0Z0icKla+3sPQkC1NpgEyB3XgWlhUX9RflN6s1694Fi7M6yoSxkiGTcdz63qmv1OLlCGvKErW3/7Mw1Ujf4vU6GFi1v1iW0o/o91pVGJ1sovWjXFW2Ns45vKs6ezprIImwd+cd+C/59KY4lmEYTHlDuDSsp7sJBd9GzR1VsN6TW8FgI3+4tMhw+SZxS4wRlNIxdIguFnnioIaqmsnVG4iCAhHav+CbSl74yZWim4600kRYjh89bq91DRAUFHpUShy+2B16U+Hedj4U4Cjrlob9etb4W5YSFbRab6Wm+Y7tcMGUrLlO9ZSWnVZdWXUqHk7KfLzmqTQvI9gznBvxw7m1fRszrCMTc3FrayVuExTKvNS/rIjOUXc2EP9S/YzwsIjFc1e9tm16Ds53KgJASX2bHuLxbUEsRio5ODtEGB0VtZ1aP934rUo5LZuSHRhxmEtQ4uo4jx5cveldS2X1GZxd1p0diqFkqDchM4zk60tfRJm0K/o7ygae8S4wLaHcCFeiPRL1yerBix8pyMBwxADlHb9TYB+5jmIKK/b8FQuvpFIlgJz25V3Mf1t8sUF8KiWu1cmSttDamqMj5buQPw0Z1T2Z4IWBqIvtWxeabhIGg9hcnf6tjBCTthQU4YGLnJRKOmV4+Fswl9G7CxFnH20+h8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tvOYtvyKMts4JPh721dicBr5ohzp3lgj0RwHQehYzrUUN3CHOfcJLrgrSvOo?=
 =?us-ascii?Q?4Zrgx/7hvXnnDvJjnOAaJ8yeT2OX3Cy9fbmLkbm9IcGiyF/WmMvnDXBCNqqx?=
 =?us-ascii?Q?x5J3RAv561sj07iOu80SyejfSZzb2pnB5Yc/qIgEdlQLc350R1ZcD9TalM2B?=
 =?us-ascii?Q?+eYdwHYLRtpy5BSBsb4oHWT8EFDg5ppxrHN+Y1a6luFFY+zH3Xir4ukDduM0?=
 =?us-ascii?Q?b/tRH/m616GAyckUWA7EpGTJH7t1N08eQ3jsycsG3EKue6hMnG2GbN03lCrb?=
 =?us-ascii?Q?LVtRbfrpVrrv3YzHiKseoVwbhviFI/tYPMYxb1JQHIGY8cWAzKAZUXYP5R2q?=
 =?us-ascii?Q?0gJ94ImqZ4plOxYOxc8/MY4X8EVOxtX04qwV31WBjJd+ByUGs1L0/PCADYmA?=
 =?us-ascii?Q?i0OwXgY2UGtnKmJmntnfgRUVMN22Haz1c055RsvszJT3LF/jDAI9Zuxu6Nop?=
 =?us-ascii?Q?5RNytn/WQczW+JqlzXa38e5oS56Ie+q21O/4suOybuwXkLIwBV0iR60MMQWy?=
 =?us-ascii?Q?ttP4qH+9Gl0oqamBYJsybZc7JJc4IbwC5NkLGL3kZs9TnL85TOZShL8JEmrw?=
 =?us-ascii?Q?PdDBJu5Dul/0ZwKu9OMsktzoi0AbE9VuqfxCiGvONzKvuwmX6jKkebhqvBRP?=
 =?us-ascii?Q?ZwLqzt1k5/uz5eu0LahY5R7JkocQyn2+kUucpVNWw0EbrAvcq5K9kAANNczp?=
 =?us-ascii?Q?t7Wl9d3TYcCHqf2xUBoed2PpoE3mXNP9KYmdxr+2/eLO7h+zI8IWTs9oBeWT?=
 =?us-ascii?Q?KIcPCsZEOTIAPliQqKWBdiGC5CPSI9EpUx/ldobUNJ71o3SDtPEvxXK9FfVz?=
 =?us-ascii?Q?5qjlFi+yW6vATn7Wva3uyI5Qs+E0AVh7/m92IdXlqb58VvxZS7jb4XQbWpzQ?=
 =?us-ascii?Q?HJnlaLZLdXfbVyFyoAMjh88al2dUHMm1dB9zQda596phpPQbKp39mxBEkyRL?=
 =?us-ascii?Q?voWMFCAc2eeampf9asC+qBI6lW69Yb55mB/6e/Y35xGfov6NOWm+6svgRy5m?=
 =?us-ascii?Q?lbit9cPfVnMtJUjci69GGwbSo2Uw0rJhJYR63Ij+p2AEb4InjNwI/0TPWx0c?=
 =?us-ascii?Q?NuD+IMf9UTy1jAyA9INXomHmCtUYNSDHUkCBgl6qwekZfWFP/ODSlWgzS4Hi?=
 =?us-ascii?Q?XHYCaELTrxb6OEN0cKQbMO3XuMMisQlXijaGc7zYEeD6JmuNrepI31+8MMtp?=
 =?us-ascii?Q?0bEDAP+2JTVGmctxS5k0jn7AIxV6Ms0rtOp9TIBMg9dDTwSQXDTHMX5YXbKG?=
 =?us-ascii?Q?uPKmHVKwDWHBOB2Zfv6T2acc9FPceJ9h0N7ML+L6I0lTaa7AXvCy/Esf48fn?=
 =?us-ascii?Q?eQMW48Y8pl9JMzCS3uGwn3/B5gHwMHYJQvkkCHgMdSOOI2WjtEWTmLpaxWju?=
 =?us-ascii?Q?msWhWpfzi5e/OqLksI+dshek7JATJBDwv9bgLzvEwQAnVw2lHSO5aGccOKNL?=
 =?us-ascii?Q?2WNSP1hJOIk+BKxmIZxoAU37Z5fnpGSyrtaPX9dwmmtJ/XeOudO4mlw5lDTq?=
 =?us-ascii?Q?enOhzReTFmy1pb6sNZu0Oo+sxxYju5Wf2Blxv93tjfs4nnq/lem94a/yaTyH?=
 =?us-ascii?Q?CkQFbwMHsWceu5QmfEpsKK20JiJc2s6D+JLtjmp0VgVXvib6CH2x6xdY33jn?=
 =?us-ascii?Q?ox4Dd5jVlIYTzY5KAENFwqaipOvUCk3F5XmnOIbqjfEHt0ThLeqr6ScdceU9?=
 =?us-ascii?Q?vAvTvtpmhRcHZ3cLEHQNz8Ii8i3UGvroK2c8te7gCIhQpEOaVPx/UVW1h5On?=
 =?us-ascii?Q?pSjKwtZ8vH1l6zhNX4ZdaaWyjWm5Y0dRdKTyPgjQadkCbQTyCWEE?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04b2abf3-ef44-4e17-6ce2-08df5a529c46
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:24:56.8436
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0qEauqAbyVPW7YBw+nIht3WVgbDrLE4pwl0tDmvOa1+QiVXMw/hdFbAzK7I4JhsIXv/ZWsxK1W5BqVTamL8AsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9005

Steal governor is not safe against a concurrent CPU hotplug operation
because it can change active and preferred cpumasks during the governor
sampling.

For example, both active and preferred masks contain CPUs {0,1} and no
cpus_read_lock() held. Steal ratio is within thresholds, so neither
update helper runs. Concurrent governor and hotplug may race like this:

Governor worker                         CPU hotplug

preferred_cpus_valid():
  cpumask_empty(cpu_preferred_mask)
    -> false

  cpumask_subset(cpu_preferred_mask,
                 cpu_active_mask):
    load preferred word -> {0,1}

                                        cpus_write_lock()
                                        sched_cpu_deactivate(1):
                                          set_cpu_preferred(1, false)
                                          /* preferred={0} */
                                          set_cpu_active(1, false)
                                          /* active={0} */
                                        cpus_write_unlock()

    load active word -> {0}
    /* {0,1} is not a subset of {0} */
    return false

/* Useless and misleading */
reset_preferred_cpumask();

/* Skips schedule_delayed_work(). */
return

Taking cpus_read_lock() in preferred_cpus_valid() alone would fix the
race above. However, CPU hotplug can also change the number of active
CPUs between collecting steal time and calculating the steal ratio,
or change the preferred mask between making a decision and applying
it.

Hold cpus_read_lock() across the entire governor loop so that sampling,
policy decisions and mask validation operate on the same CPU topology.

Fixes: 27d47ebce4d6 ("virt/steal_governor: Implement steal_governor policy loop")
Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 drivers/virt/steal_governor.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
index 99bebd3dee8c..bd6aad75904e 100644
--- a/drivers/virt/steal_governor.c
+++ b/drivers/virt/steal_governor.c
@@ -139,7 +139,7 @@ static void decrease_preferred_cpus(void)
 	int target_cpu = nr_cpu_ids;
 	int cpu;
 
-	guard(cpus_read_lock)();
+	lockdep_assert_cpus_held();
 	cpu = cpumask_first_and(housekeeping_cpumask(HK_TYPE_KERNEL_NOISE),
 				cpu_preferred_mask);
 	if (cpu >= nr_cpu_ids)
@@ -179,7 +179,7 @@ static void increase_preferred_cpus(void)
 {
 	int first_cpu, cpu;
 
-	guard(cpus_read_lock)();
+	lockdep_assert_cpus_held();
 	first_cpu = cpumask_first_andnot(cpu_active_mask, cpu_preferred_mask);
 
 	/* All CPUs are preferred. Nothing to increase further */
@@ -193,6 +193,8 @@ static void increase_preferred_cpus(void)
 
 static bool preferred_cpus_valid(void)
 {
+	lockdep_assert_cpus_held();
+
 	if (cpumask_empty(cpu_preferred_mask)) {
 		pr_err("empty preferred mask. stopping\n");
 		return false;
@@ -213,6 +215,8 @@ static void steal_governor_loop(struct work_struct *work)
 	u64 curr_steal, delta_steal, delta_ns, steal_ratio;
 	ktime_t now;
 
+	guard(cpus_read_lock)();
+
 	now = ktime_get();
 	delta_ns = ktime_to_ns(ktime_sub(now, sg_ctx.time));
 
@@ -243,8 +247,6 @@ static void steal_governor_loop(struct work_struct *work)
 	 * module restores to active if CPU hotplug breaks those assumptions.
 	 */
 	if (!preferred_cpus_valid()) {
-		guard(cpus_read_lock)();
-
 		reset_preferred_cpumask();
 		return;
 	}
-- 
2.53.0

