Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067070;
	b=koAqDMjuOYier4do2+kpzXTrPxkzcRci9Q5SqZdk0z+hypUMfHAvK6HDU2Kokj6EFJW9
	 VmlgmbTBT/qWOS6HRX6/FcGkFyVmDV3GTZyznD+NM6AHqwbSodAmK1424gWq6+LVON2EM
	 Phytc9iFif8y0K1tQfZ3MCxQ6h2LLSidnzyGnwle7QAaRdu4xR+abTNqj6maIbPA8QKOk
	 c27hwJl2hNZZLssQ3nPmjs6AjTnK+408YjfKmAGwTyJk3AdG+zd0pfxMDzXpVavY+/yfu
	 63YbTyHfuenY5nhO2jQejSIR7OATyIGKx8znfYf0jec3TeAsz5iqBrg/C9ktXra4lTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis;
	bh=bW4x29mn89Pc5eEYEgbJ2zvl9GnaIxoiE1evLBtDYhQ=;
	b=Uew4XSIkDPtZIV36nAUniCtZqjhk8CnTUqk6v4Jilv3fUWiDr112COcyjuEzK6ySbU+v
	 B/hMwIgEaXAdD2wQ3YugPN8irFJ6XCWPxe0gGyIzVpPPJH+SpYNrYuLVqK5pULlPVIta1
	 AD9eigbgl9cZXEh205Vs5W0HCXyT/LwWM7s+zBcHD4svZE7dJb0wf8NNFnHQc0CWf2cT7
	 LlKJmnAii/MOJF9D6JF0S6kJkY3BOV9/B/VXfHih9KDnp/pof+am0Li20z1279TvcXRVE
	 l4WbCUxfIDs1RQK/4W8EwqoxO1hcXPahyvKkgA8XOeNHF5uvXw2odRXDzPMo+eZNHDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ZOMVGo7I;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=mU38vycZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B591606A320;
	Mon, 30 Nov 2026 19:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B591606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ZOMVGo7I;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=mU38vycZ
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUBksb33866944;
	Mon, 30 Nov 2026 19:31:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=bW4x29mn89Pc5eEYEg
	bJ2zvl9GnaIxoiE1evLBtDYhQ=; b=ZOMVGo7IaJtL5UXesW4ccfb1qFcWW+D09L
	Ul0uYhxbQHLPV2BbWceokiO6oR+23d+CPpgHfaxHpa0F5Pennw9elXNiDwaTUQ7N
	1uXXPIIDH+EQKsXZe8AwjX8CAAKW/kbiL4pMMYSCavKEqW9M0IP1wK4S8Mz/pESe
	TMSNLJqdTFoZtBM4O5yEfHjirtTV/CcUr3BuiSD5IvXV7phkh1loJMhLdKI3cQyZ
	gAqkR2Qe2urEu8f9yTRkoIR9yO2Kkxw39tr0nZ/rkjdmiwzRDBu9WCo4yCZHlVHS
	l0fIzutglHtwuloxGUrvPiKW5QLYDqp6JK90Fayrc47PNrKoTjIg==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7nv8tdxh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 19:31:07 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHmohE3819481;
	Mon, 30 Nov 2026 19:31:06 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011070.outbound.protection.outlook.com [40.107.208.70])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4j9d4anw60-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 19:31:06 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=isr9R1IGVvXTbLtsn4+RQtgnFAuqcfT0STb7iJebjPxP/ExkbdPPuS83ory9YfuoOwK/V7O9ACJXvJ6kjfp5J8zEbSOPF9UBSFsXmn1kc4ykH8XjiKj/sboAHvd+GTd8QmfhVIuV5RlenLjFPeQZiu1s8eKi5bP1dWFpAaBViyr4H3psEhu13jD4FIBzBsorXv701hPQvqtQ35TH3vyf/Vdm/qLIlOwPAlBegWJRDs3g9qAn/ZyDdD/rv0hm8Zd6jir84roTRBOV+Yrl4trk6U0EbjuFP2U3e46Qgv6eFHmgUogpwBjZ6GD6UuUoWnbugVzUHllayM+RhObrvIOidw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bW4x29mn89Pc5eEYEgbJ2zvl9GnaIxoiE1evLBtDYhQ=;
 b=mmxbvoy16YWB3NChW/OcUXsuA4me5x2WCJzbD82rAH2OwGYrq7mJrX1VCnXSBnx2WQZDGk2hXfQ3twHlk2aAPawfPHdXqsZkLDh4MjvWoWgoZehbJNUGVzth7wlq+NVk28DRENaC3tnMEjr+mIC0m/GI1Pbh/fpNhVSgCoJL/yOSZYp8J8p47rWwJbkZV8Ylcljs6KBhntmLqTBkNknjkQ5rM8UJgEVt5ZKPRgypd84JbCrH7Lf4QqK9HRnO5hbs7hbN7cntZQadxwhTeF60ZiD2nbr9IqWiiiaKHaRnknBsw3QSgT8xmjUsGnflgSzzsy72XiJhuvlrd6bafSpBJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bW4x29mn89Pc5eEYEgbJ2zvl9GnaIxoiE1evLBtDYhQ=;
 b=mU38vycZurfwEHVs4c4zTcdr6OOD5N+qMvBN0KebBqKnmQuBfo1EDDYek71k3VgNNr5ePZkFehM1D4ms5J0apV4CjbDQIEfITF4Qyqwnhf1hM2upJxpLLxOqO2BmDWAK4EJ1xzPk02hZ+Z7HJLkAXLD9IO73TayQkSP/fhlBD6Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DS7PR10MB5104.namprd10.prod.outlook.com (2603:10b6:5:3a1::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:28:44 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 19:28:44 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
        Vasily Gorbik
 <gor@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Christian
 Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle
 <svens@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Andrew
 Donnellan <andrew+kernel@donnellan.id.au>,
        linux-s390@vger.kernel.org, linux-debuggers@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] s390: add CFI directives for call_on_stack
In-Reply-To: <20261124110155.32552B6a-hca@linux.ibm.com>
References: <20261030231714.1319773-1-stephen.s.brennan@oracle.com>
 <20261124110155.32552B6a-hca@linux.ibm.com>
Date: Mon, 30 Nov 2026 11:28:41 -0800
Message-ID: <87h5gy2k5y.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: PH8P222CA0022.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:2d7::33) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DS7PR10MB5104:EE_
X-MS-Office365-Filtering-Correlation-Id: a14e7eda-4973-4762-c80b-08df4f1825e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|4143699003|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	cYzCIO9J3/gyiNNfKdeqarqzl2yLmpv1wgFFhTyp8ZOL2McvpTYM6LJvNwMGWXhrg0rkzjl6Vc3RR4M63pingF5mv4tyyev1bEoP003KKLzV/H3rqQkq6n5TR1U8p6Z5Kl2zbLXRL0ev5FldM4n2+ti7Dnoy+x3QO0oyJdYMSPPBel+dDgFNt13aGTf1g2yWvNd3YQk8k7TI4Lt4USvquszMayQWgoHNsgdslnDR2mPgaMXSgtRMqSzmYGB7DRUsOBiRjJGneb5wDjs4crjyc4A/lFwxSztC3i7ZBXhKEBS3By28CqUIz8EY7E6qfqKABuBNUsJZI4AVybvG6yEHyskXGe9Di0VokiyOGrztmUs0erjsjYxM9Pk7KKmU6K9WDHat27xgqr6eDomAwJlIUljiHR6GjzhqgdIzqxZaA7UPtH1ciohjgsqeWI1V18FcWmvI4CrkfF0W+FBdlFrrV0Af7D6V4jwePeJMiwODYe3Gx16cI4d7ZfclkyBFYL4ukZB6fud7V5TojaBS92D3pwyLqmfALPS1n2R7KGY2ic8jBpcDFCFZGwU7GML0IWfH08mNKrEiQQG6w1AQUgTFlAZaTh9Or9orG4l1AdoQ5f/LPvAByANToDSuq942BgbI
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9/fBApB872kg9Wl7nPwUhfIP4LhkAJC8iD83dN0G6/KOyw9eN0hQc2D+zZkv?=
 =?us-ascii?Q?kqzzMqIFGItvFABvNvzzoPctYC1f2FdZac1El5T/nsyafh8M834wWSrH/uwk?=
 =?us-ascii?Q?NyYPixyHvajAvbLIOCJlJ38nANoKE4dc9NIw6dpzAUoXxfBuVawLvG+RLb3R?=
 =?us-ascii?Q?cu+Rwrqc8xrjIt3DBmrqnWl3o3lvefOpoqDOQchmMo+QaqAccrmyJkTATSKL?=
 =?us-ascii?Q?pJDPZfnDYGbk2FWzVFbVcPMU1RATy0zCsRxg7dz9iyMWWOVL8leLIqYbYY9t?=
 =?us-ascii?Q?yNUSkUm10zLglUSMzo/g/iH8nx7s80PyNMfvtRQzduB8djbvPNE+/Fjds80l?=
 =?us-ascii?Q?jiiamVWOE7YT5fZhqSvHZ0uYpOSSCOLHXWy1MBonhVRM33je5cmgYYPTn+ox?=
 =?us-ascii?Q?EYp2B7HD0Zmia5kdawwNag3D1fM2e+x2mjN/yG1+qgIYSIbgrBiDGi4dK34p?=
 =?us-ascii?Q?pumWYgPqqxAZINgC9YbLZ7Wid84us2luPNuLkMfHzz4z2quuIjNescHA8wtg?=
 =?us-ascii?Q?+aikkgjnbkJFdA+2YDrjSAwS5YrSsSeRiEGWqiRoGt50Lhd9dz7vlw/nAWpW?=
 =?us-ascii?Q?0WN4reUn50wPF+VcBSWYlDV2s2vEEBvZW+VBsi4VS8lVugaOVGM53/2dDyCz?=
 =?us-ascii?Q?x/JQtndDnXKx4yV+CcqJj60G3fXavANBunqkV19FEyq7ywcF0Pb+slygKmyw?=
 =?us-ascii?Q?HuggmnqHJmKbkHkR/jFB8RJ1AELRVqhjiiEFuMqIAYjxUfs2M5gWcacgvtZV?=
 =?us-ascii?Q?dmxAE5CRIy6rAdc8aCxiGUDC1Iqstm9NU5r4mb+PKgOVlsGi2TbzgVvhOPxz?=
 =?us-ascii?Q?EFlNjidViiYI48hX0ifLxItxUTbEloHJxy4jSUUvnxRiFg00BJHgjf+NG4PT?=
 =?us-ascii?Q?+/9FpWEgo1SoZYeofdMYdYUc6Kuhq+1owC6M8BtoZ+xDltlOawutMliKKybP?=
 =?us-ascii?Q?3XLcEzOlXRQW/ORVga6AYU+M1H6kuewYp9P5mm853oekUTOfciGocjWIGqOL?=
 =?us-ascii?Q?rOobG1/aGLJdLVXw8lOOKyhxGF8/XThw1dcGZypreu8bxgtAOw8hZgY0wfaf?=
 =?us-ascii?Q?jNEL7l3vUAvUk7sq19fI1HZtq5lunYGS4ejcQxoxtRuuDG5klRlQYsfllWWb?=
 =?us-ascii?Q?sNXtvJSJ/axkNfk7eH9TwvZ6/2yG4dnpekz8AHFEkaVJ2uONsPZRID0AVkqk?=
 =?us-ascii?Q?bSliYFmPqtl8I1g7XWqXUIerZRkb6ORDSMZu+84IROgxRwy0CGsm80+FYSaM?=
 =?us-ascii?Q?DzoL1G7IrCSgAgTC1k5xHiuGT+KQRrWQUvR50AR7FZST1+AK9mt0AycQSukP?=
 =?us-ascii?Q?WkLoRshdcKvLH8jTyHzDug3YiKsK+0UKtAIq8qA8xd6suKPkTP3eP6BnCsXR?=
 =?us-ascii?Q?R5+20gxYeZHzlBXhYMEZqo7mHgBuZxUp7UwD3lItw8JCavyH8BSwvDL1g9sh?=
 =?us-ascii?Q?AJCeHxTL5DDrcann0rADvmuv0QD0vrfvGuFpgMM+dbabz9J41BGK5CJ9prX9?=
 =?us-ascii?Q?9jEQFbhED9bdkt/N8mRMxDf46C+m+k91AxD3RAFDAThPWaRqZklfhl91WfsO?=
 =?us-ascii?Q?AANYkG3Xt4W0t8HINs1YgbhznpavH5gHdU3SqxLaxqmkZxjtAMVufPGBQPCA?=
 =?us-ascii?Q?MhQozyZpLwASmz27H8Q0kqEKg+FJPIM+q2ZaUpiwXjtIvWM/C67w2FIk/Gf2?=
 =?us-ascii?Q?VmdxX7yXNEsap/L6xHANlSn+Hxovk89/XtjquNrT8TmVBl9amZNjjexISpBD?=
 =?us-ascii?Q?I13vZhaOJFCzhEQilvOkmQ1B8cJdVdY=3D?=
X-Exchange-RoutingPolicyChecked:
	fJ7+my+iQfqbURTX8pLk2r/rfxuUE5Ptatkmyn4x1iiGXvLbHod2nfq8TH+A3nc88qdUbjewxVP88/ufxg/T3m2DASAoTh0TdjY7uqrUudwF6u+kBmbaOrA2VLGXkgNHGn2g8NrEqQva85tBQjigzUk0zB2fx11plNpyxVG++nPqg4OYkw/jOD6nMCJAX7LqnybSpzueWc3/lIBlhwfBAghgWDguGKiD4YynUBxOmN7GA3A5LJnQn0NUe+WHcpdhFaPFLu81JxZAKYfQUlac88PxC8+yyv1xI1sJAwcn9gH+28+7LhygnLUc/yPjpRROE94yna9Ce79g/dkfAk6ULQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	wm+vnMSUewAOoX4tB0GC8BKhkFgoa3j292DcBUCIcpmP9aNa2OVVEIURVvZjjpIjph4yaA+E4qZydjo62aY5HLEFqo3STrdRehT1Mxj7Z0awJV2N8XdM8L1HKyRQpILlY6HghJzeCjTVKOaWZa5+z8vbA2BnsDpM3a+cSDgLmCCWVox6zTCalz2SthgGmcFEIw7af8ofXy95+mj1hF4yQrWE++6/QypaSD2dylYWIr3SRPDT6rKscI4nJ/OkqrbUec0jtjVICNVAoUobIysCE0s3LMVezQK8NXl7eYE1TdLyjYMqA8HYC2H1xt+4A2tiaMFnPfMAgTugpDKZreOJgQ8SjAy+3ygnOgUDerFd56zQIOkv83rJvky9/7ge8Hpfh41Q/Wi1lbIHkjit57hdt3Bhq4EXNeK7M+Iv5bXqhuaduMxRId0izsc3PiVDGiBTYBBo89QJ4qk5695i/DdZR4OYkfOP5FkZpugc12TF5Xg2HMQ4hYKyubrnQMVPhwiCgjtaUv1u8zDLoXwnx7f0bwe/yAafo2VT6J1ipFMFvXnxkG2gRSlRFoIHH2uLvuA3pWjZFdJ0RLjsHoJdjRipduf+9F4nkLzKTeuD1EkSnFU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a14e7eda-4973-4762-c80b-08df4f1825e8
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:28:44.5141
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U7R3A0c+uHR4uG/RuyXJTlBJ7O7KxKnU5mpKMoJEmZOrNWPKMg6W4NCNEGdYxVMHLlz9dJ536u4quHIkEhNC/vqJOJ3B/Jik82FedHIQS9M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5104
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 phishscore=0 mlxlogscore=923 spamscore=0 malwarescore=0
 adultscore=0 mlxscore=0 suspectscore=0 bulkscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300077
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3NyBTYWx0ZWRfXwn7M1ptFD9uN
 x9jxU907o7ol9oFES7QpmfwVbweiGLX2+0mU1yMKCBD/ijMgMX8MnKSG9oqeKICiw24uHhviwKF
 9Sbk1oIGu4TabA7SpXS4vJhIrjzyS6gM/ARiaCzQnLgRpf6kLXVc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3NyBTYWx0ZWRfX5vpiMy8o/2I+
 b/4s2rbljC9qS/teyVi1nk9F7mlPm37o5tIXSmpd/ZXxIzsMtVbA2O9zenF28O/8KAlBr9v3Wju
 Q7ZJ0c+bgwYY9ursr/pFZ3Qt3MqGqvRGhJN5WLK3kblwoVCe307UjXilEzHnZyvyr9a9j2Ehn/Q
 LwBEJY7X31m/A7kdBRS8mAA/+Y6xCJvHNJ271qxxG4C5PWxEF72+rywwHFVsHeJ9lv40Sakzhy7
 0Otkf+EgaGYUl2Wa6Kaa2KbT39ahmsrUQ0/PMXY6uWGmrQolx4IgTC8MIBnNAibmR0RVrHdsNEv
 WxTP2rKyNBS7kHATDrWBVLWzDqO18IIgPu61l2tt9p7zLFxDTYCjC4/6O96Pc39fbq+tstX6i5q
 aKM7lKacLXqgeo31b8/XMhfx3vC57vzFiTYZS1kUnQ/JliUY2uOMRzGz6U+hF33Dr+m4ScN9Hn2
 lJqoJaUR1CgoCNv/L3Q==
X-Proofpoint-GUID: 8E_kNpoYmL7EWoO17sQ_6rcJJTdMdrbk
X-Proofpoint-ORIG-GUID: 8E_kNpoYmL7EWoO17sQ_6rcJJTdMdrbk
X-Authority-Analysis: v=2.4 cv=eo9KXYpX c=1 sm=1 tr=0 ts=6b0dcefb b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=17FYL03jAAAA:20 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=4y6ffcx9BbnVZogFFskA:9 a=WmVTiCyuxqgg3mnwYu6p:22 a=bA3UWDv6hWIuX7UZL3qL:22

Hello Heiko,

Thank you very much for the review!

Heiko Carstens <hca@linux.ibm.com> writes:
> Hi Stephen,
>
> again, sorry for taking way too long to look into this!

No, not at all. And my apologies for pinging you just a few days before
I would be out for the Thanksgiving holiday!

> On Fri, Oct 30, 2026 at 04:17:10PM -0700, Stephen Brennan wrote:
>> When debugging s390 on drgn, we experience two issues. First, when a
>> panic is triggered on CPU 0, drgn is unable to unwind past a stack
>> switching event[1,2]. Second, drgn is unable to unwind through an
>> interrupt exception frame.
>> 
>> It turns out that the reason for both is the generated call_on_stack()
>> assembly. It modifies %r15 (the stack pointer) without any CFI
>> directives describing this change. Thus, the compiler-generated CFI is
>> wrong, and drgn tries to unwind using rules based on the wrong SP value.
>> 
>> To resolve this, use %r10 (a callee-saved register) to store the CFA in
>> a temporary register. Then, emit a CFI directive describing the change.
>> So long as DWARF CFI is used to unwind all leaf functions, the value of
>> %r10 should be recoverable, and unwinders will be able to use it to
>> determine the CFA and continue to the new stack.
>> 
>> I've tested this only in a QEMU VM using drgn's vmtest framework.
>> With the patch, drgn is able to unwind through two stack changes: the
>> change to the IRQ stack, and the change to the CPU0 nodat_stack during a
>> panic on CPU 0.
>> 
>> [1]: https://github.com/osandov/drgn/blob/97b613c23bd4d100a61b3b06fb1b5097fcef9f61/vmtest/enter_kdump.py#L69-L74
>> [2]: https://github.com/osandov/drgn/blob/97b613c23bd4d100a61b3b06fb1b5097fcef9f61/tests/linux_kernel/vmcore/test_vmcore.py#L19-L25
>> 
>> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
>> ---
>>  arch/s390/include/asm/stacktrace.h | 18 +++++++++++++++++-
>>  1 file changed, 17 insertions(+), 1 deletion(-)
>
> ...
>
>> +	register unsigned long cfa asm("10") =				\
>> +		frame + STACK_FRAME_OVERHEAD;				\
>
> ...
>
>> @@ -196,15 +208,19 @@ static __always_inline unsigned long get_stack_pointer(struct task_struct *task,
>>  									\
>>  	CALL_TYPECHECK_##nr(__VA_ARGS__);				\
>>  	asm volatile(							\
>> +		CALL_ON_STACK_CFI(".cfi_remember_state\n")		\
>>  		"	lgr	%[_prev],15\n"				\
>> +		CALL_ON_STACK_CFI(".cfi_def_cfa %[_cfa],0\n")	\
>>  		"	lg	15,%[_stack]\n"				\
>>  		"	stg	%[_frame],%[_bc](15)\n"			\
>>  		"	brasl	14,%[_fn]\n"				\
>> -		"	lgr	15,%[_prev]"				\
>> +		"	lgr	15,%[_prev]\n"				\
>> +		CALL_ON_STACK_CFI(".cfi_restore_state\n")		\
>>  		: [_prev] "=&d" (prev), CALL_FMT_##nr			\
>>  		: [_stack] "R" (__stack),				\
>>  		  [_bc] "i" (offsetof(struct stack_frame, back_chain)),	\
>>  		  [_frame] "d" (frame),					\
>> +		  [_cfa] "d" (cfa),					\
>>  		  [_fn] "X" (__fn) : CALL_CLOBBER_##nr);		\
>
> The patch is fine, however this should also work without explicitly specifying
> to use register 10. Any other free register should work as well, since the
> inline assembly is sort of emulating a function call to a different stack -
> and therefore all non-callee saved registers are already clobbered, either
> early clobbered, or explicitly clobbered.
>
> The compiler can only chose between r6 to r13; all of them are callee-saved.

I see what you mean: CALL_CLOBBER_##nr and CALL_FMT_##nr are both
ensuring that the only general-purpose registers available to the
compiler are callee-saved.

> Or in other words: I'd prefer this
>
>> +	register unsigned long cfa asm("10") =				\
>> +		frame + STACK_FRAME_OVERHEAD;				\
>
> to be changed to
>
>> +	unsigned long cfa = frame + STACK_FRAME_OVERHEAD;		\
>
> ..unless I am missing something, but "_prev" also relies on this already.

This is much better than manually specifying a register, thank you. I'll
send a v2 momentarily.

Thank you!
Stephen
