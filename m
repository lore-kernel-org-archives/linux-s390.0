Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075206;
	b=Acb9e81UK9NFUKeEb8MO3/EKCNV7Gq5+dhv6geRuvKcA5GpmeVnv18rCPxJ45qzgOUNu
	 AHmwo7Pp3tlXqU6UyPGEPBa6u7/o2U9k/OIklhsTQAJh68AdnHZJ6ZVVEH/TUzisQgC9R
	 D7eZOkJRLFPCgLnaRdb7FhAMnUArAneLLzM2H7vvSwc8EBz/Bt4tqUBNxsJTwlWFfsr9N
	 FJto4KkwnsUC6IB5Re21s5I+REpGZVQKlIeJcVDksBFeVYRRp0XYedKj+vgO2oZQYweMy
	 vOVViajfEkaPXxf85orOkoTVCTv8hOM8cyNwJ5h9cq/9iPcd2BuCYS4cvSWi/K3SGYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075206;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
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
	bh=WbUWwfmow1TLgsT+3EF5r7Vw+50mcj0TicNcxysSnYM=;
	b=yaT5SlE51pH3PYxFd5KPQIYHZlTEzBNMSr4kkiUyPER/j2qaHtr1bU28NuA8qowMA8ON
	 zmQJctXRDXc+Gs10ww3ZalBYzLwx4z6LFKoOGkX9kdDNIgwN1s3fMEPjxVM5/PCYORSMy
	 4C7VRbn224i1mu2mSpJCXfRg8hJFs7P9C7M2RH2YPjBm/9KqzELYmMDQ5qKidaHQ20CHk
	 gCdEUbehuVANfLu7KnFfTTtkafUvfZYdnSXKYbpKmG9szUVKtUVJ48k+VlbthuJukJG1D
	 JhBdkq6vHQDSPclw0kjNKeOPwFlC763cJMlkWJnxmnxUjlH/aQFsy0Kp4pvOZ1pgDlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=zA22BvzE;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=buBUFWPz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D1A606A32D;
	Mon, 30 Nov 2026 21:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=zA22BvzE;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=buBUFWPz
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKZ4LT2451187;
	Mon, 30 Nov 2026 21:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=WbUWwfmow1TLgsT+
	3EF5r7Vw+50mcj0TicNcxysSnYM=; b=zA22BvzE90CGOBXuV3maonBHWbPWw0Pm
	rqZ8BCAxuCWXJp+5LlXca4WlxtE5+xLEErRmOjAZjq3HS+ByH8WmsHTscdTWQdfR
	ynSf37fIGuIW03vYJ2txklGEIwPgZXfQlIV/ibww4oJobshb8mtzBk4aNgWPZhCo
	nVX4dT5vZdnJjNtP5ch46JkdT8NUPk/VnYb4YLlpj1FP4FtjeB0LSe8yinX8Rdrg
	qV4NXGatXpdx3gtq2YkGQ6Zr3KMNrfCNVWSGMT6WaXYSKBCq61tBUe7Hk8ynlEmH
	SwsUM5zE2g5fimhINI6yICzkvX7rQWhDwqYt2m25kj83GyBngBrC2g==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7pjrjk9f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 21:46:42 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6AULe8ZS3690106;
	Mon, 30 Nov 2026 21:46:41 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011042.outbound.protection.outlook.com [40.93.194.42])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4j9fmfm325-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 21:46:41 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vb2D1oxDLaznCaTYTgZui69S6XNLL5F4nZw+U+1IZUyb0BLkU7kwbDDksRUML68Bs8apycqZkPQPlCHlBZ55FxkES6ewkHeYbuxYawpHK/+uZJtH1V94blWGtXswwrzgfiYnlYpvh5ojlZwWuyvBkq6acNivoz9GOWMYlhUM4uu7kLmP/zuEbMOIxavaZZPYwaU0r3veRVZstca0Ox7H/S664Sl3AAFWdomHhFh6D4BJtcQafLuJW/nzkmx1K2lo7cZFzx2sS/gJqdtLIhDBvwEgfcoUzQeQiXHYUjaBkLkcUu2xVE2qT3OWCCJkVtPJHijktYVmWcU1g0/KzCxJ6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WbUWwfmow1TLgsT+3EF5r7Vw+50mcj0TicNcxysSnYM=;
 b=kBkGUGD9LpvjFLHOo4Wyjfay1r/zeu1EBVBLYepnT5sCUAUUdp7DvBWHFlPNtYI0tRzO3QLZ+Y32rvSf1bnCvogdlKGMF0FrnDv4NZ1oPeJYT9O0U24wYboz5ig5niZZvc6vdRUouftDfbphKwOkKuhW6gU9nMdcs0/8sygiKrye4bBh2LelKBGZHnGKWrIrLIrcYI6klG0vodjFXnyYcZJTGx2oWeFARelKEOyBiQB4aBqx9ia/TN/sgtgwekQTHJgc6Sdaefq2tHTqrkqrGP4xYy/1YDyauJ9hxxfjzdWunjWn1DYm+b/JAmjNRKCDVw3UFaGPJn44Wf5jvsG89g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WbUWwfmow1TLgsT+3EF5r7Vw+50mcj0TicNcxysSnYM=;
 b=buBUFWPz0wgNBiJQFyPKqbd/ENGPqQp6GAgXV7s/W26XnmCdQ7lwUW0OVquGmFjIlUNS+05TDv16B2uz8SPM0Bo37S4YpD4LpNosU1S+MOK5vdjfjuqca8aFFVVS4UjLjLLJkLvZvj9JmCfLeNpe2PQ0zFIIYLOcwF/SQ7oamdU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by SJ0PR10MB6328.namprd10.prod.outlook.com (2603:10b6:a03:44e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 21:46:34 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 21:46:34 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, linux-debuggers@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Stephen Brennan <stephen.s.brennan@oracle.com>
Subject: [PATCH v2] s390: add CFI directives for call_on_stack
Date: Mon, 30 Nov 2026 13:46:28 -0800
Message-ID: <20261130214633.170560-1-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0177.namprd05.prod.outlook.com
 (2603:10b6:a03:339::32) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|SJ0PR10MB6328:EE_
X-MS-Office365-Filtering-Correlation-Id: 39532334-1b48-40b5-c672-08df4f2b672d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|5023799004|6133799003|261009223027099003|18002099003|3023799007|56012099006|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261021135927099003|10067099003|261022075727099003|261021121427099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	OGsiTRa3FZYvq+ELCpyElsynzyoRmtQYhzQQCChHEF06ZDZVxv8A5SVwzYwUbhoLvNPVXsf4J+5rJEsK3SBT+Glh/n7MKlPX4Q8gI0RReUAGZZ8R28tB3QfbzairwGiXb7Fo4itjG0S1gAEsCG+go07UFjxaTW6+BTZuZdvJ1MF0iJICVPhsetEqI3qBvsrsFwTBklb3C7/Me6zsogrkQzMGeCiDNQqnymF4qZs9k/6tCZUtggkDXAnib8xqnL0NPdx6nBIltVI86Ri0tSzdAH8MNKm/wWrb8rhso9QXliEpoNFMVHaB4WP5qlU2NotycIRzyFxyA3BHhdKRQEy4uPGqkhqJ+R4RtkXoXXmGl/gmvMPtirs526gUuBL/77OsR7z43tRtlGr7a4d/WUucsTIumvtXmrZB+QwbKHBXP6PT+Wmpcez1bXGfyZFTfuc8Jv4qxOVvGuiqtEiPLVaY0yK1fHap+2oRXv+DFaxR+5Xz16buEhevTn3yvIBTAnax/eW/us2UKmxjtEnhbAxO/pWCnKOGeZ2m11Qp9vyqYtHFBSxWOU2YmEQHPy7FVRRsmODbByX934aVWB4TztGAZAnC32UtZ1BVhXesv7/F9DtFwTJZJt6LRfyinkTh536H
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(6133799003)(261009223027099003)(18002099003)(3023799007)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021135927099003)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?To2qbRl+pBeCC4NGaoJoauVnXRF5RZoXZuQcYmGsZRKdcbwYldcDbeb7j2my?=
 =?us-ascii?Q?Dx0kH+4gAuGINV/Uhs5EJ0BMoH5QWR0YAtr5jTB+ui+/rNVkJEm8Toq/sxU7?=
 =?us-ascii?Q?HJ8vFbBJOjDw5NbDCZJos0Z0kOIaxz8emocuR0OWEgB4E0DjUp+R41fpGt4K?=
 =?us-ascii?Q?Wa6+UVWvD2kogjQ6CHbNrm5ETvuvDhtwhn+qgBPIAij2wF7kGimQmKdXsB09?=
 =?us-ascii?Q?rCVdUV3UnU1ZlmAGTSav5XJVyF/TJCYTVVAZDkdy/5J7KAzwOhKGYWvZQT/P?=
 =?us-ascii?Q?hhfiZxNrs/sAiKQMHuk7f0KSUkswokFNzo4YhaoXkup0pRtdFo6zP49mpCdA?=
 =?us-ascii?Q?wKTgX9/Z7B31IfwZ8rMxKp/fJY3nqfWqazhmIvux49CUChyvciMDCp16hyoY?=
 =?us-ascii?Q?/GUxHIIqcgd+1FwAM7kcEjciWIiPldEJv+OauiQlSMlDtJz6HuuHjvcka+5p?=
 =?us-ascii?Q?SeU2ZfF4yyvg4BidbJHS1V1nKTCgi93fAQsct0M5cKiu6Bx1v8+MceaXAnML?=
 =?us-ascii?Q?T1cw2ox8PKFgIbuH0N2ljIaprbimb61yxVSLfdh24JKGE8es/h1SwfWbMC+R?=
 =?us-ascii?Q?5DNwOT++jOLcndJPLnp96xxjB18MSWR0MIS8XWpsMDkDzL5tMuhwirTix970?=
 =?us-ascii?Q?Vb8d9fSjOfmUpX6+FprhANyCixBnvQk+Ep5GsvEG2Rl0Bkt9w80yCE22Opwc?=
 =?us-ascii?Q?zr5zIo0oMMvuW1Y9LIjfbix5soo3zF12tWr1cZZ1dMwLknbPrCOeHR94q3GH?=
 =?us-ascii?Q?Ikr/CBUgO5Rey39HWZu0puDay3JMJWH1k0/91xJ1kLW0jfi2TeRmkIQjfwSL?=
 =?us-ascii?Q?iN/ahulaoID5FmhuMCQuYuxZtObz1jLSxbgc7nEe/BiD5ggtR4J0w5fnzyMD?=
 =?us-ascii?Q?jxAW0F2Nzz7NQyAp61YjbYD/83q61cLZSf5E7GWJpLBvfOqyNTF1068go1nZ?=
 =?us-ascii?Q?QhR4OdvQbATW1QRgQ6KVAteM68ZyslMsO6ICfCBbE2KaGSrgw2J8oHivBZI7?=
 =?us-ascii?Q?U0I5swzhuXOjRlG2isCetO53C+84HoJ5KTeDnqFlMJjw/bXkQbxtQAz0qAW7?=
 =?us-ascii?Q?EHVvfwEO3U2TAehaWQgXyD83ZeQ7I5cWMZQJ40OLN7TmWRGE0xkd7aWpS/xo?=
 =?us-ascii?Q?oiVFycSOHiCKpMo5cEF7zxLZCMgWZXJD7FzHckoxyEC4Pl6/0LaLcsga3xVE?=
 =?us-ascii?Q?VlTmrJ+B123F6x8wHuZWj6EbX7cajTC8LGeHYZsRfLpIZrKDTaEa1280f2Ph?=
 =?us-ascii?Q?C2XDYM0qopo+WnuJ0DKf+YCwySSJQGYET9lEWVNpFnyHd/vucfuvF30o+b+W?=
 =?us-ascii?Q?Y9Y67AaYkhDP8MTjZsEZK/skNQnvagTzNdjaxSf2h14tWe913mfy5FpCwvsg?=
 =?us-ascii?Q?DR5iMfvQbozFMqgUQImAokh4jmqr0SwgDAnGumo0Er2wOrU6I6wthbjhPUqr?=
 =?us-ascii?Q?LJMuUIvNUX+2Fd+0PggvZ6ES9TVgAv2wFywryW3y9XVWwVJdCdj0k2BjKXrw?=
 =?us-ascii?Q?ifNCXV/mfTO5AnjMrYLI3N9hm82+w9kcR3CIVEhugSobMCpKeFbiaTsmnv/y?=
 =?us-ascii?Q?BmyXGATyk9LcsL9hLHdNtDlR2Lq10KEnfRdX/T8EaEglatyBWkMcKYXfGnvh?=
 =?us-ascii?Q?FT5Ez9743kf4hUgERh91O1VsFU0v0f3dsc/fF8QtXl0NpcFZ3+5sgqqcIouC?=
 =?us-ascii?Q?uEWEP6FXI970R994cWnkIsCyn6ApcusBLxt9tg9FckinFyFO1XhY/JXAuQIk?=
 =?us-ascii?Q?UofsdkhDKO4djOJR3HSTYjPiM/5SuK8=3D?=
X-Exchange-RoutingPolicyChecked:
	CjXV/wFLmFofGADgxMZ6FF7JldS4Ud1B+dmGNaJuETiXL7rpg6VmnRNVdgptyt+vh6aRvO/hPgeNzg2CZtuTNXdQUzDjzoS1Ualork0c3FctsQZWOkKXo+hhYxmgCSUzIpYpqi2b8K/dIDD9oHr7wKglqJCXXRwSGeR5SDjcogrZTEqgQ22VeIOZ5pG+9s/9kzi+edMUvPIC9QK6o8yU24D7uGgtS3Lm4kreNZAhWy58rGqWgvz0zOpBMN9GB5GQE4/jR0NzGDriNe7Eh428EUxioo1sl7x4JI2HVgdmtsOtSk/a4jKfUFPo6EwIPIw1/MrTQZW4UOaZb+oE+05yzA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	cv/ewvqzRe0+HuqwxfFn5O6NJiVDsCH1Tj9K9J5sOeLia2VS6CF7K8BwLMZaC+wL5VQREBxIjJveaj7q8xaqCZ07SEI8wPJoh5tUwufaDGe+2BJP9+zYTkTYqiq6SQ2yHUiBX9+nT7zfjI4/hws0n7I3KrKvQEomiWnazGwVop05JpNphDC/TDeqZS+5ei1uJ+cbqSJ4YO5IDDD7Lxv/pCKdhs3PSbjqi/SIE3wjSLraslA3V6IZGu6FTczD+oNJ2MAJf+EzfIjs+7olxS/43CP2iV0VKp4Nw0hBgm0CBA5cNph/dCLxOQmDHDP6cvYXWVNAZznM5kQ0nuaLjRVCxdbps2lb0ZuAbewZT/ExiovCRF4gPVa9K+I5FmdqKyfgUA3hocoiGRuQ4KfV3eckYkFQBDzHRIMA7ZmXTITOm+YwU5fifAzffdq+j4dRSW7v2kPzBylaJ3Q1lLjeeubaVZTi8+QVjdQpLZYatt7JCAiCU/K5Qqor4LZxoHI5RB2Id4abZ642vU+M/jfggSltDoV71zDFmHEOBDp5uavYTEMJtN8+Opfim/F/urVq/JQZIbOdWJc39Otmhdb7Nw+2F4ya6WR7VkMq8QrHGDR1+nM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39532334-1b48-40b5-c672-08df4f2b672d
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:46:34.5214
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: invzZZ/pAW2HgnYu6PrxRqtVCiQ+HBfem+z5I4potRIRaQgnToGn8eIRodNSxV0nb2BhEOVXl8M+CqeupWax50dk38D+6P6k5/BFMSd69FU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB6328
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0 phishscore=0 spamscore=0 mlxscore=0 lowpriorityscore=0
 suspectscore=0 mlxlogscore=999 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300087
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NyBTYWx0ZWRfX2sqO9rUtN0bL
 Qdj/fBYidQIDjvyELcp66xetG+4M3I9FYpHkpezMY4Id8jy2WmMmoVHEiOKYbQpN/Ci7E7QVIDt
 g1tJbJGXYJm0sYTnc9bDw7XZxOzUP60nP+TSMg0YKeOjAHx6b6MAV8vFgqHk+Vlk98bVGBDz8dg
 +aLIf5BDHh+fpWfIgvRhHL1PdSwmQxKde2uUkYgzJ9Mgsyd51pBWv7Do3iMRjV/5kEmZrg8ZKQ8
 hWkSqz55nnG69zeuhhf3AaySpMdHcdXcQdXtzjL8y0dqVfBs1LvfzDwUnYe1KrbFY3l22U7xN2A
 DsNUrJGs0qROvGDykViOrM6bWPyw2wM6oFj8/PquxhnKfsIAlWbLdwVfyePbTXpSR6C7wH7NI9K
 bOgpQypYsBosA3yF2/ss8d5+VCy19ssBtojHYr+ue2rqGkpPeYxgJxEWj+dSDmHq5ENn+VsIrX8
 Lmmt7Q96YVKYgTDNI9g==
X-Authority-Analysis: v=2.4 cv=F8/C5ahN c=1 sm=1 tr=0 ts=6b0deec2 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=17FYL03jAAAA:20 a=yPCof4ZbAAAA:8
 a=4y6ffcx9BbnVZogFFskA:9 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: a6VI4ZJZxBIVisP9WF9qF9v2fE--uqLI
X-Proofpoint-GUID: a6VI4ZJZxBIVisP9WF9qF9v2fE--uqLI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NyBTYWx0ZWRfX2EdhIMRritTZ
 tUVUM4uF40yeBv3XYUx6qHU7Vk3FSVwFkzMEt4RVVvoIdICVamU7o8cFacyhUHQFbD9CEtnBhtx
 BjCAC+T2eE5xH0gAGwhxa3NT6D1dMRVIIBx7IXziR9YkWoK/u+pD

When debugging s390 on drgn, we experience two issues. First, when a
panic is triggered on CPU 0, drgn is unable to unwind past a stack
switching event[1,2]. Second, drgn is unable to unwind through an
interrupt exception frame.

It turns out that the reason for both is the generated call_on_stack()
assembly. It modifies %r15 (the stack pointer) without any CFI
directives describing this change. Thus, the compiler-generated CFI is
wrong, and drgn tries to unwind using rules based on the wrong SP value.

To resolve this, use a callee-saved register to store the CFA before the
call. Then, emit a CFI directive describing the change. So long as DWARF
CFI is used to unwind all leaf functions, the register value should be
recoverable, so unwinders will be able to use it to determine the CFA
and continue to the new stack.

I've tested this only in a QEMU VM using drgn's vmtest framework.
With the patch, drgn is able to unwind through two stack changes: the
change to the IRQ stack, and the change to the CPU0 nodat_stack during a
panic on CPU 0.

[1]: https://github.com/osandov/drgn/blob/97b613c23bd4d100a61b3b06fb1b5097fcef9f61/vmtest/enter_kdump.py#L69-L74
[2]: https://github.com/osandov/drgn/blob/97b613c23bd4d100a61b3b06fb1b5097fcef9f61/tests/linux_kernel/vmcore/test_vmcore.py#L19-L25

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 arch/s390/include/asm/stacktrace.h | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/arch/s390/include/asm/stacktrace.h b/arch/s390/include/asm/stacktrace.h
index ac3606c3babe4..024280d4cf919 100644
--- a/arch/s390/include/asm/stacktrace.h
+++ b/arch/s390/include/asm/stacktrace.h
@@ -170,6 +170,12 @@ static __always_inline unsigned long get_stack_pointer(struct task_struct *task,
 #define CALL_PARM_5(t, a, ...) t, CALL_PARM_4(__VA_ARGS__)
 #define CALL_PARM_6(t, a, ...) t, CALL_PARM_5(__VA_ARGS__)
 
+#ifdef CONFIG_DEBUG_INFO
+#define CALL_ON_STACK_CFI(str) str
+#else
+#define CALL_ON_STACK_CFI(str)
+#endif
+
 /*
  * Use call_on_stack() to call a function switching to a specified
  * stack. Proper sign and zero extension of function arguments is
@@ -189,6 +195,7 @@ static __always_inline unsigned long get_stack_pointer(struct task_struct *task,
 ({									\
 	rettype (*__fn)(CALL_PARM_##nr(__VA_ARGS__)) = fn;		\
 	unsigned long frame = current_frame_address();			\
+	unsigned long cfa = frame + STACK_FRAME_OVERHEAD;		\
 	unsigned long __stack = stack;					\
 	unsigned long prev;						\
 	CALL_LARGS_##nr(__VA_ARGS__);					\
@@ -196,15 +203,19 @@ static __always_inline unsigned long get_stack_pointer(struct task_struct *task,
 									\
 	CALL_TYPECHECK_##nr(__VA_ARGS__);				\
 	asm volatile(							\
+		CALL_ON_STACK_CFI(".cfi_remember_state\n")		\
 		"	lgr	%[_prev],15\n"				\
+		CALL_ON_STACK_CFI(".cfi_def_cfa %[_cfa],0\n")	\
 		"	lg	15,%[_stack]\n"				\
 		"	stg	%[_frame],%[_bc](15)\n"			\
 		"	brasl	14,%[_fn]\n"				\
-		"	lgr	15,%[_prev]"				\
+		"	lgr	15,%[_prev]\n"				\
+		CALL_ON_STACK_CFI(".cfi_restore_state\n")		\
 		: [_prev] "=&d" (prev), CALL_FMT_##nr			\
 		: [_stack] "R" (__stack),				\
 		  [_bc] "i" (offsetof(struct stack_frame, back_chain)),	\
 		  [_frame] "d" (frame),					\
+		  [_cfa] "d" (cfa),					\
 		  [_fn] "X" (__fn) : CALL_CLOBBER_##nr);		\
 	(rettype)r2;							\
 })
-- 
2.52.0

