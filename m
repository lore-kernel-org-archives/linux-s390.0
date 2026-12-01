Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143935;
	b=TX9JYMZv20zzdw0L08eSVWNhH4C0HJyKjENz0ZAtVvTWo/MqtHVcKImMJJcM5YzSd92c
	 Ms7gzJ6VOnHwu4JbDvGwM5T7DE1lgjG1zj7MnHpLIsrlHPXuBg3yzPiLafp9wf8sAgID1
	 hpB+nCX7XjbJlnMdyg29a7Qb+PIYbOc2XH5vqeiaZ7CyKs0NQUQO76A3YbsKSf3TKf6lo
	 0La+M8gMy49ugyqJ0KHP5r+l8AbUk0Mi7dPzJKf2+ly2wX6BS9HUPsW8cFNUlSr6UwYcu
	 rZowvACMQcW+SN0E2NyKxoLZQnMZqqOvwUl5KLEHqYfVfYWLzxpYBtoDDuLwlrDxCTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143935;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info;
	bh=KQ7kFc3Dikfc6nh7lJqnYCrHZytr6DTqxHA4gUvWPnc=;
	b=o1xsbsJVF2KkzFwSL7hZPRMtSh4nJnElG7nprMl41F2cu56609tarM2ssU27sAdmr54l
	 2HPq1+s6H0YYrMKMaQLBFsXRqv6hyepj8yeqW+9N5WN62wpFdqnBeipTBgbFVgfdAkGKo
	 M+LzSHIa6gUp7CxbJFUVQIrCpU6t9lAS7K3U9Bpw+MzoMdM89k1jG9vfof6THInryr2DP
	 3bQ8KoesKeMIIq3gpdM1sWDXqgU/2REFG3ftbkC8ByPfbMIPF+sKg3q9oOi7o9K6OhYIb
	 /YJjO3kSIl6He4Qnr0WaTU9DQ0ICFWXuP/oVFHT2zsoeFrGTumKq08Jvo8ci9RxO8JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="e/uLLP8L";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=SgxpKndc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF64606A31A;
	Tue,  1 Dec 2026 16:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=e/uLLP8L;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=SgxpKndc
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1BKWwf640273;
	Tue, 1 Dec 2026 16:52:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=KQ7kFc3Dikfc6nh7lJ
	qnYCrHZytr6DTqxHA4gUvWPnc=; b=e/uLLP8LQH2WcNV7Y7o187WyGVYxUzJ+rA
	0Gb+sUsh5Mn5Y2jLxhHk6XsJvwgYJ1EpvLPVpcic5cXfB2SkAAB1JJwCJGsgW6ih
	GdU22MfuQb/4hCk2/MCZmdIJM065DeeOBZhwKm6MJokR017e8nLScmGh6w71ndMG
	Uq5LDwHeYq9rIA+0Yg0jJzsoU/5IhwVzoIUhHTiiIabIATu1PP3Sf96eP7QvSZ6p
	HszPo6BJYO3E8sEauMoi1AZC5csDZfCXL8X7l0D0ljuaEugASsYjVK8J6/YZblmb
	A5dL9ckunTC2FhGhkwGQmyKRtvfPGN0a6iNkM/ljhcPm3L1vcjtQ==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7pjrkyrd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 01 Dec 2026 16:52:11 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1G37J33265759;
	Tue, 1 Dec 2026 16:52:10 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011001.outbound.protection.outlook.com [52.101.52.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4ja1dwa51t-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 01 Dec 2026 16:52:10 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oItFyLaI6UlDmPznnb5Yqv7ASm6NgNu56hYHIcVuce5heMWz1Qng6+B0Q8aDlJud1WNal2CSq4MCXIa9P3RrC0dPajpIPQ7wlkv1LSEBm4cRQprfvZOzsDkVV2IpDh808LHArzaLBKfc2KKK+5bMozrp+0zxWm+1svWNitg8pYHFKvDgnYpgeH/u0ZUCnmqTy35XVagBuI77budeXetmAw4mLK56ZT0EDqNW1xK/qUL+jkDbYdNF/Q7cq3HDxmfTnKPku5ObHG+FLobSQGlpOpL+qY37VWEQ5uvLpKySPWeqTh1qVrtBwZaamhRgecgvfP0ZYFBV5+ovsI+r1i3jiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KQ7kFc3Dikfc6nh7lJqnYCrHZytr6DTqxHA4gUvWPnc=;
 b=mWz1KiJ59XG4pfFgNuhxyYehbZ89oP5/C7AAzpVIkdm+EGwLSifuJxSG7DpHUf9BfKByZkmxOQSbM11Vhw5EduYtBccUFin1R8D4wUevm49OfJlxibpGhpusVMxrLR2jk6sy5U2kZrKNws4vxJ+I7mHDCABPf2lPUIWbYRZbWkytfhlI2F4Pw0Kw184HGIYJL3xxiWaBy6ulRe7VGlloUPf4l+2unfwoGL9osmXz7eOjBBXDKOS9gasUNAKZZZHydUS9S5zCDR3LPTvu1y1xv6nsSkto/BZGd30Y3rCgZAXzr/Tswsq0fBhXOZfsy/QW+o6+sXrHZObh3kIhLehdMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KQ7kFc3Dikfc6nh7lJqnYCrHZytr6DTqxHA4gUvWPnc=;
 b=SgxpKndcQ2n4aURptuTp0mXR0dz454qLerED3ekH9wCK6r9eOOmVOYmAr7NrBsCLi/95/4t89xIKqO/UJgcMyBcMnXS016tr+urHWSj4Cul/+8ney/dPEPEmOPMQywdH76zoU89zMrFj3u7CalDt15Q2Wci7dFJKox2Xf5aK2KQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by BL3PR10MB6140.namprd10.prod.outlook.com (2603:10b6:208:3bb::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 16:49:31 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 16:49:31 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        linux-s390@vger.kernel.org, linux-debuggers@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christian Borntraeger
 <borntraeger@linux.ibm.com>
Subject: Re: [PATCH v2] s390: add CFI directives for call_on_stack
In-Reply-To: <98eaacb6-a089-45be-aa4a-de38cd4fb458-agordeev@linux.ibm.com>
References: <20261130214633.170560-1-stephen.s.brennan@oracle.com>
 <98eaacb6-a089-45be-aa4a-de38cd4fb458-agordeev@linux.ibm.com>
Date: Tue, 01 Dec 2026 08:49:28 -0800
Message-ID: <87v75d3q07.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: PH7P221CA0002.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:32a::13) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|BL3PR10MB6140:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bf44306-b31d-43b1-3712-08df4fcb124b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|10067099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261021135927099003|261009223027099003|18002099003|22082099003|4143699003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	iyufne/HH9Wk1q+03Y3jXB3Nyqzk8x2DUgNBD3xc9mCgC1wg2aphFTPHwprJ02eXrrvYmw53W2n2cChuAQBIF8apbAInSInc8CkVN4C2OztqviQIiU3kgusFKQb8ZqZKQZttYc9h5KKSHeMg08V/FP8Ok7DnhNz4u4tq5bSR5QqU26MFQ7j5CDHmONkjFWSLHkxhaPSABSDHgbHlOFqUVAi4Q3a/3Y63vAvUB61VkZAuknTTTEFUPinvr1OwPvXzC7n071wHvBDwXCvhaZGVNbqTAoLd9NYvtmsXijzNAHKq/i82y60y1GJGfBde7QkHGLRbnNKnwfsN4hKP107KbmDNhLss3eFxg5QN2cmy8fc5xn2CVQMuhwZyzqehTp6vqMh6edfVC+yYJ7LBUrOG0zvoIGLKT4SJT9f0VQJO+KLj8M253VC+yBZMmyac+bUe50wcbbBaWAdWHqzkjE4FPYB9dQ1SMWHaVIp+9+89sgdw2xnmn3g10zy56oeYFFPv3OsVx3GVktxQgjzVvEIZfLE5A90RvQoRVdE/ZRKZf6sSljzshUbzR3xthYPeTGv4WpPhcF6ec2kbjWq84/I5zF84SITKdlcMi/4/d4OjgFu1WLf8KrpZ7Z4bAh10RQIG
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261021135927099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4ZKKrIQ05NNhAk1+1lciQKAFWsQ4cSQcC3WNuLVIfjef3puhDUp/86OJesrs?=
 =?us-ascii?Q?uic/DfypOwk6x3jLymghcYpb9WzDWMdiahmCv/MiAgysMRZG1aY4jAOGBcgu?=
 =?us-ascii?Q?UXz/KXtQ18iq55kBpl4VXaMPshw5JRWZ4Dg9PqRuEDMfZ1chAX9dhbNOgPwO?=
 =?us-ascii?Q?IcPNBk0xIvLAODkGegoydWYRY4oeRcS5/RxvmrEKcwS7YrYWEfOoxev+LAjd?=
 =?us-ascii?Q?x4MrQ+O88Rks4jpkTXycmk24XiXf2+HX5nB18BPZ4spZuCcNprbtubSz9oqM?=
 =?us-ascii?Q?loAChcItC1nv8Pj+TPZypTaDi6So8DG2h3lFBDmYYU1rMDNZfI2tRv/FJFdP?=
 =?us-ascii?Q?XrdtDX29n2MusBnWKoePMTaghRFDIdmdYFXyCCUHdf2ukRe6Fn/svkmx+eKS?=
 =?us-ascii?Q?AUBE90EfSKBkVU+iMh+UntyadlAsHIp+3vQCLcoqI+RVuKW7AOu1DPV11RvE?=
 =?us-ascii?Q?48XAHKZ1kNv4NUhrEHAF6Pdb3llByJiPEfbG8x8ZQgzp/gx/9T8wlAaW6/Hx?=
 =?us-ascii?Q?TIAiwg2eeR+FkjOGTQSVQSglWxF+IIVc/n4x35yMWy4ByDXWq3M7vOH7ZbDH?=
 =?us-ascii?Q?Noiw1t3OBpTzJYuECTwTeKtQCLGuD878nlGqLXtVbPCX8QuVfRUJSXWP2UIC?=
 =?us-ascii?Q?gUB2WB1QLTGeb+1Gmj4Vc63e/2wMAZQDGPvxBR20Uw8q+F3ZGQfFxK82pTEv?=
 =?us-ascii?Q?giJDTxF8e6Hh0zOaCXno3OY9xfBa4MRnVForBT7M9nOcKQJ0IK6sEgfY/tYp?=
 =?us-ascii?Q?LBXfnyvLcZ2aBfrVvMJ0I9lB/JqxyqyOswyRSNarSlX3agT2lgWqYksaom+g?=
 =?us-ascii?Q?+MankyHJluNBEAJuZR0OPWr/caxbuQCU9nbFZgzwl6pDihEDjCWqVMNXyy2z?=
 =?us-ascii?Q?oiMNarfl570MyfLPVFUBY4ZJv1IO5gyZky+35WWK63sokPWMS1Q9HdCxyEam?=
 =?us-ascii?Q?fvSbSOfHaO56EXA8sZqMBlZ6YkCHlgzPBzoYg4z8/IIaHfTeZ697IeZJXaBH?=
 =?us-ascii?Q?y9IXN3QN3xv3Vv3LXwPxbJ5CrDs7Jy6Gd5EnEjGROsk1sPQUoAZuseyigVq5?=
 =?us-ascii?Q?wUeNxO8ic3tFp9W+7OdeSt8Gy87NaDMbH/OM1UIY5VzY4mHh2IV52Ug4S0mO?=
 =?us-ascii?Q?zwOD0YHZ09Zpmn5FHD04cgH5eauZfQXaVOTqDLzf2w9IrAVSaYGzox357gCP?=
 =?us-ascii?Q?aBu6UpMuYHPIQCej+s4JwZltY149uAdkFMhUY6h2Lcfpl9hi9Y+uLftwv8ag?=
 =?us-ascii?Q?hfOQJYBwc2O/z8TpF8Q3XoclfKBy3S9q7ktAjQ1gq8mamE6jEgsfSOD9slSq?=
 =?us-ascii?Q?pH+GcVxAyMhvoG2xPcj5SqslN2dJ+xd/BLuJJUwSM1K6VDgwL9Rkv+P9iKXR?=
 =?us-ascii?Q?Y467+XTjUQqXEIXI1MICdw9hqQefr3QFutbjQdrZ0KivC9xmbxh47VqsskXZ?=
 =?us-ascii?Q?u+j1YzvnWks8DwtgewTqxthplZIbEKLaRy3ZIkEoiS5letWC3zTbFLsWZsw6?=
 =?us-ascii?Q?RfJTamtZBQ/rC4JYnbHlBm+rLsxuxaOJnzpCXapM6dMDijh2pPktXN6Adv1u?=
 =?us-ascii?Q?Res7l0ZCtnKzK+KSsokRhz3uI57HyuswWBQNrM+SelZwKFeAun+bM71mW1D8?=
 =?us-ascii?Q?PHJad2MH2LwB0X1waUkKJKWI2SZbyAGSuxOZY2M08PbS5i5sCuueV617IFGT?=
 =?us-ascii?Q?4mTHCQUYWm8/aocSQ7YkDb9qFkRhvv+ohIaGYwxP097swmEkg+DOF16u+xdq?=
 =?us-ascii?Q?Z0NkaZVZnCQBAQqdrc1229wutUYUFIk=3D?=
X-Exchange-RoutingPolicyChecked:
	bkLmwgSIviwVFmbGNZGkVbY2zk1DFzEEMncpvAz8pdw5FdL8oqshbID/rXsjw+FBF8ge0xhWoerKikeEs1xvU5+2YrHUh7RM+JUs+1q8gKcMcAX1r9Vv2hNg0PSW8dFJSei7ntiWWDMPbQuyfs//OxadmJn2M+FCv8snDq/1TDeSGl+DunKzEr8fliZSog8lbD93pzzSZyifZMu29zUgc+KUwrJAVpdH0EASXwlLGyPO2Onw6ObMH1t0bWRrfoQTXtsk5EC/rHPvH7QEtREVz50BePc7ZrpKDlRR6GHpEXzLnXnbB1Gs7dZCsVNswhgUmnWVQ1N/dMRFeVGMj187LA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	PLVYIScspHIPeAUoUb41sGRdf2hPOPsJU4hhfcznVY2Sv6GUAdNxm26W2I4vRx9sPzEYpOvS+EN3ipiq8kOxSedxDlr+78w0hp+RmB+NJooBXGZYJL6maPd4g2bYXuXM0gyE9lTxue2+CPUr3FQ/iBPz3BQ9PJmS5jefQ1ts0h08gpC6UGxo/NpNeyliT9iLoAcFps/iXYaiJmGCDZdceyE+5y6fcEet0ZdIbGBcjT94Wboh4hbTE+3Fc9G2fvs5NFC9KN36jDTUIMiaCmJ/BnjcpoZSKaeqibTSRAn3hbpPdXJkkSRW86sizJux+X7mfzYOcM2x4rURwq9T84VCb3c2z1yGYKC6+deGeAwBLn38jEcev4meYWEbfKILwNkp75UEbtqV1u+c/FDipC6KJwLuLSyQ9UJOLvL3D9+NR9kjHYYLOWJZScUAuam7LHkq4+8UADpb9CnlAEq1qdVi55j5RALMZefIZy46t7Knu/7fGEmC4EaZ21X5EskVDDzDiCf33aYzx/3hifFT1E21beQWvlZcer4LXBfWHtnuBpbfKlULvYI2xj9M5++7vqn4wdWG6nme3SMeQeIVXU4L9Ly7jUbvCgmrp6fpXbpmu+0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bf44306-b31d-43b1-3712-08df4fcb124b
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:49:31.5656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zmZsBoGYCPCT7pTNaO/VmF+jgysAqz4O7KlnFJT41Sb4QNVEMPfwcMRoTIMaNj6Br5X2vKwjJZlq5uVoEVQZoZgz8FRnhfu/2rW5gIplpto=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR10MB6140
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0 malwarescore=0 mlxscore=0 phishscore=0 lowpriorityscore=0
 suspectscore=0 mlxlogscore=999 bulkscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010066
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NyBTYWx0ZWRfX+eTB7ZZBGTBI
 vpexkxhaDLDtLZ8NJYeWFKWnoiJJf8qL7gJUre+OCt2Ueoh5Ml5lZ/yqmgBz+kYWOYWbpVzaz6u
 InPMXtoVADF23GJi0zb8HCbee8eEiGIqpVsdqkBlh601aU3mc6vM/6SJDVWaSsoustOjgZzrh+Z
 /H3IE3a4oIEZZR2PfEsYnhvxUlQq30uBsvY21ZRPIUSR9e9y1VEgoqw3DAa5XgOW0TozZqo3bN/
 WDcATFMFn4FbbFCnoC7A3CITijxLWG4Bk8Klj9Jufp0Ggn1a1m1oHW5X63CMYfIUrnRTmnuVSqQ
 WlqPIBEMGl4eGQwZtdJjVMbzXvfS9PIT9cRJOuMQq00Bhk+VLfi7KrJIWaPRcJcnQe9vF20TnI8
 +ANbpeNApWIM20Y09EzPTbP7IR3yHtyCWbkF3clP/TQsJEv4ZvY5yDhyecqOPiJ45XXOmCBTYoj
 jquLeXsRcpaIAWuKzCQ==
X-Authority-Analysis: v=2.4 cv=F8/C5ahN c=1 sm=1 tr=0 ts=6b0efb3b cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=17FYL03jAAAA:20 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=NHV7Ha0uC3VOG44dLV0A:9 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: lex_lmITTPb80mS58Olhc521ie8VNaBI
X-Proofpoint-GUID: lex_lmITTPb80mS58Olhc521ie8VNaBI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NyBTYWx0ZWRfX/LAVCkGblpAJ
 zmKLpXX08EnmDnCOQcq6pSMSydW0vBriOo7/g8nLTl27555kBM/dNvv3sRRvKiK6bHa1TzsGyFf
 hzM1VAPznJqhBZCptOvopKcktA2Bub154cuJceJqYSSAt5t44DK0

Alexander Gordeev <agordeev@linux.ibm.com> writes:
> On Mon, Nov 30, 2026 at 01:46:28PM -0800, Stephen Brennan wrote:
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
>> To resolve this, use a callee-saved register to store the CFA before the
>> call. Then, emit a CFI directive describing the change. So long as DWARF
>> CFI is used to unwind all leaf functions, the register value should be
>> recoverable, so unwinders will be able to use it to determine the CFA
>> and continue to the new stack.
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
>>  arch/s390/include/asm/stacktrace.h | 13 ++++++++++++-
>>  1 file changed, 12 insertions(+), 1 deletion(-)
>
> Applied, thanks!

Thank you Alexander, and also Heiko for the review!
Stephen
