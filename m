Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796983047;
	b=woyJOJmaONY+xFNzLMkuI+/mdwWqrB5KxZRbRvAWJ7CZIRBCGRvxt3PULangdwp4Sork
	 r/VNoyc3LMElj8EfLmrpCx0LLOYRFgax9JlwhHDpp9H4mUVC5sSAfYBbK6N8Hs+BFD4L2
	 d+44fXoYhYT6AvgH7kb+kY5hqkzeXTJ//oVBiig8CP9xbocu+ACeo5N3QIW9Z+KN5bnte
	 Jq9tepvJZ3xsTk24naZD1s2mZGc8fIbTniyB8vYLiowgnqqj2pGHxAuMLg1WeXd7QKUDF
	 b6s0h3fefcpLqZ8bt7Hpsf7vw4p45RqYW09g7lbedI5QdJreeAp45fMZS/QDVG6mLqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:Subject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KKrfnTwcUsQm+LbsiVpUxDXP7lKzzYKYS8RuiBBZ8Ck=;
	b=sjkFKQHRB/n5/dwgR8Txr7ke6zA11AX4v6pSiM2gmOrUBaWsce4W1vNe+KlTUzCnK93i
	 WJUIi6sPpJqXsNArNl9XXLGh/3c25DLorGrTc3RbD1XSw4L+Nzrf3WBJGrIfB9q0sPlDq
	 6SCb6R0EYMLtkV8xWprKfi/X2zgNkXtgeWDwGeDKxQouuH+6qYPNuWquvqAJ6jjBG64gI
	 SwAF2QxsWRYg9KT0ATe9lGGn48dQqxgtG1REMmIYTAKN9hwMQhPvLPOPsAl/3xuiNSYJ9
	 wX0QBRuv7cPl4QmsmP+RYBZ/HFNYPbV9PkL19oaasTuijh8oMZKDMbWL6iyOLe3oRBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YAWo0pxA;
	arc=fail smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44089606A682;
	Fri, 11 Dec 2026 09:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44089606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YAWo0pxA
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90HDo925780;
	Fri, 11 Dec 2026 09:57:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pp1; bh=KKrfnTwcUsQm+LbsiVpUxDXP7lKzzYKYS8RuiBBZ8Ck=; b=YAWo0pxA
	C7e2lcDebEjVSYf4MefJt+cCKd4Y7VPxLSjLCYdYuiXnfrjvgfyCQtFnL2Icux2X
	EqDmAIUPqmRw3f8mLeEqlcUDYFj5Oo+vIQd5x5wpiAG05C1MMSVyPVOaiKXvxdXd
	B9dUBrkbr/LNg4ZxewHj1AibTUIGUUXbb7v/EmlN/SuHuJkR0g1d/wGXy5QFCTrU
	8YXYmPYJ6d30+0c6v9q7c4S5/g1v5lwv6iAdoFfwJSNOpvEmjBCH5a34nS+/eYiT
	sPV8hh8Xr+6JVx7Ss2kKdzmElLai5jnsADHU5hPWL+AqyLokozwBNVoBUMQOobCx
	pHaieYlJoeOZLA==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010016.outbound.protection.outlook.com [40.93.198.16])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78utc96-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 09:57:13 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bsEJ38IMRANpJrky5d2M4kvseokcI9qGgl6JoAZ9b6PiMDdR4Xfsp/44nDF2VsnBhfWCcyK+pSiqFykt/+mwkYfArK+To02Neq9LaKB6u/H5Pv/TF3/prtfohwf+b3bKvkQMO0qIVn1v7Uj6lCiMW3SPuZGtEPGuYQrRuCEa19Ee7135Vco1YqJJBGKDwJons+wIpVRceR/EX9LOCqLMjU0b8Js481dgE3hMJhg06y5NbcyjrQhqr3Wl9HXbO69YONaa6jqjTk64ILm5ZhzijEyEcJA4oteXWJA1ypFjwOk1pmIVFEZIyIMCQMSEUaQBplM5ONcWDbg1PRym8G5zvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KKrfnTwcUsQm+LbsiVpUxDXP7lKzzYKYS8RuiBBZ8Ck=;
 b=SlVpXE5P+T5rlZc7ragu8eKcBlCqRdUxJoWhF5yD9M7s+/1SGMng0C2tlJ5Cnx2EoBRjfPTP1oadd5pAi2hqW5bAH4kiLVdQ8GZ7RfUzLuBCsew773XkZ798oSINZj14XQNWjbXwLPXwHs9x0IS8HIG2yRc+GHLzLSjPU9xRUix6HqguvnepTbd1ISu9vQmldV19IfzPkeT34gJo9O6XiRUcz6I2zjhfGviqrowy3g7F9PhSkiQfHiyyyHeXKH+vL61UTUImLbfEJ7jQi8lIaUC3AySkamGt1nJi6w51a5taiPmtjs0hGGsPIo3EkuHZa1IJA3lFdUcCODb0+K3AjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=de.ibm.com; dmarc=pass action=none header.from=de.ibm.com;
 dkim=pass header.d=de.ibm.com; arc=none
Received: from CH8PR15MB733677.namprd15.prod.outlook.com
 (2603:10b6:610:31a::13) by MW4PR15MB5231.namprd15.prod.outlook.com
 (2603:10b6:303:188::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 09:57:10 +0000
Received: from CH8PR15MB733677.namprd15.prod.outlook.com
 ([fe80::5c92:7306:1e77:327e]) by CH8PR15MB733677.namprd15.prod.outlook.com
 ([fe80::5c92:7306:1e77:327e%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 09:57:10 +0000
From: Ulrich Weigand <Ulrich.Weigand@de.ibm.com>
To: Arnd Bergmann <arnd@arndb.de>, Robin Murphy <robin.murphy@arm.com>,
        Sven
 Schnelle <svens@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Mark Rutland
	<mark.rutland@arm.com>, Joerg Roedel <joro@8bytes.org>,
        Will Deacon
	<will@kernel.org>
CC: Catalin Marinas <catalin.marinas@arm.com>,
        Sudeep Holla
	<sudeep.holla@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
        "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
        Christian Borntraeger
	<borntraeger@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        "linux-s390@vger.kernel.org" <linux-s390@vger.kernel.org>
Thread-Topic: [EXTERNAL] Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390
 accelerator driver
Thread-Index: AQHdiLTDBaS7aHgxsEeYnQM6i/HQwrdWcSiAgAAYbQCAAAoXgIAA+y0AgAALtwA=
Date: Fri, 11 Dec 2026 09:57:10 +0000
Message-ID: <f801c11290926e3ffe44f2ca240e7cfe28f060eb.camel@de.ibm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
	 <20261210144240.351272-4-svens@linux.ibm.com>
	 <15fbf9a0-b6ca-46f8-aabb-49bd06494244@arm.com>
	 <53949b15-1a97-4612-8d6a-c2084c736733@app.fastmail.com>
	 <160e7ab9-7139-47f0-b9df-fe231e3f93e9@arm.com>
	 <ee8f0dc0-08d6-43d4-99a4-6346f4d3f0cf@app.fastmail.com>
In-Reply-To: <ee8f0dc0-08d6-43d4-99a4-6346f4d3f0cf@app.fastmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=de.ibm.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR15MB733677:EE_|MW4PR15MB5231:EE_
x-ms-office365-filtering-correlation-id: 43c85501-f980-46f2-d9ed-08df576d1fce
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|38070700021|261022075727099003|10067099003|261021121427099003|261009223027099003|261102123227099003|56012099006|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info:
 3qcuv6FKpPO+P6Nygy3JpAiTYaVBsrbE+lgSkr4LxeeE7gCENcsFfxsjKp3h7KQKXSftZ3R91zxTiB8yE07tiKY6Z/kRsrNXfHz1bqgLEku9f9DBRtvCXOJ4PNjXWxKlTc4LD5CKmQZni5aws8gbG6ear7xiurPd1YXk+Ndad3sgM1SMdsT+LpdUGwS442y4yI0F3a5rmJX32qLJYhJrAuenNE5X+4yR3QLiNSe6N/u9DJT/A61Cv8b+jzREJbz/prRCgVGptXtHQcjM9G1tZBO3RzTS8WJYCWhOMAg/fwg/yWeFwP8ifPoVkl1QTTI1Kyoa5S6gUKYraZdZlFZrTfxs6faOJ4SrIOgBf3r+m63ZecvbgHvdx3bpBHuILX/otq4GUeP6KqRZ8jsY3pBaCd1x64NbBvz45fgzrBFD+2zcufw9AV59XhhaTjVgoCxKbi+Nobev7m5Mj3ottGFgwDx3mOrDYfZ5vv/kY1+Z3xDV63bV0FGA61gSXAiNMm19OQ9n/YaFvjh8f84SEJHPdRZGqHGzxnZoT3QlBCTRUEo6G9gwOjjoqVIFfUpyDmJ3HFQpT/We/hOIuY6JkTpkjGpLPY5TQHODUSw0vxgKTiq4sPqUgU/QnnbRrRjBMyNVceov/8OXkMbAf4FqdeJmREVSev6hzmUPlnha94f3oI/gqgoVhh3aAaAjY4YfveV5B080p81rqNbDltB49Mq+Iym0mNL9kdF2wWBjtSPH6M0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR15MB733677.namprd15.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(261022075727099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OGJEbjVoYkRaR2tjOURhenNLUVdpZDNmR3lsQ1ZSUG93QjBzREZOUzNUTGdk?=
 =?utf-8?B?UFFlZHZZWnQzQkgySzNDYWxFWERqYmtVc3hWRkpDWXVQMFhGaTJuMWdaZzVi?=
 =?utf-8?B?OHpzWU01eVJCbG9kT0ZBeU05WXdvTkZ6T01GVzBIQVF6U2MrcTgvOUVEc01E?=
 =?utf-8?B?UVNCbGRDeUxtS25xNnM0VWFNZlZGK0RWUEhhUit3VmhzUTUzRWE2bGNlMHhV?=
 =?utf-8?B?WkVtWTFUWjFEYnBRc0g2bk1FL3crb2l0QmloL0FCY24zaTgwOXE4azhOQ2RM?=
 =?utf-8?B?cFMyUTEzdzQwamhsOXNRUGdSUSsrT2xFY1JoNCs1eFYrVGcvM29KU0Voazhr?=
 =?utf-8?B?VGlvdjNLNk93aTFWVC9ZWTMzWDBnWFM3bnd4YlRiNXZVZG5hNWV6aVRmR055?=
 =?utf-8?B?SU91bEtqalBWMEFteU9KeHlWN2lFVXF1dzZObE9aMkYzRi9UTzBqeHh2MmpR?=
 =?utf-8?B?WFI5VEt3Y0FnTFBUc0krajh3cjdsMFl0VjVNV2dwVURNcmRlV3d6R3F3U1R6?=
 =?utf-8?B?VE5PcUZPWVcwY3poMk1EMVIwQ2Jpa3VvWldXOVR2K0pXZWdjNUloQ21hcEEx?=
 =?utf-8?B?UFM5cDJhcjE2dnl1M1JTeGZyemtVaG1BMTY3VHBHSUVuVEZGNHFxeFdwNTVD?=
 =?utf-8?B?akc4cjNERmlBdEY4a2hOWnhqUzN4NU1TYXRHY1pKTnBnbnpsYzFqbTRjb3lD?=
 =?utf-8?B?Y2lEUkM3SXVCQlR1L0VnWW1RdEhQWmZLdVdabno1Szg3cGJBM3NBM3p5Wm5E?=
 =?utf-8?B?dWk5b3ErYjRta3hUZzlLZStNcVR1Nmp6ZGh4Nm5GMk1mNDB4Ukd4OUpZSkVY?=
 =?utf-8?B?RFNNL3dHVWVRc25rT1VDblZDSmlLelhuM0Z3cjFqVkdtTVdMdSt6TS8vL0Qv?=
 =?utf-8?B?cUJEK0IwbjU3QkZERmZHVVd5Q0dhUllxLzhxRjd1bmNndURIKzdXd3Y3Vk9p?=
 =?utf-8?B?S2t2dGZiT0hOLzB2TzVLQW00RHduQnhkU0s5UUdVVTBZQjdSSTJPUThaSkxK?=
 =?utf-8?B?Y0NOV1dCYzdtSmtzSFpXSExhdDBZV1lqRHpLZi9BSDFIYm5YWHVLbW5zMWZW?=
 =?utf-8?B?cHROM3d2WHo3WnFvdy9zV3pvM0RuUVBqRXlsV1VFZFJLOWQrNU8vVHU4YThP?=
 =?utf-8?B?OXBMZmN2aXZKS2ozejgwQmpCMzcyYzhXWVZvZisxejNUSDg2TVpXT0Z2OUpy?=
 =?utf-8?B?S3VLYW5GSmNyZmZxdEZnaC9nNFhRNTR2cGhsS1RhZW5OK0RUb3RJZVNBZklI?=
 =?utf-8?B?OU05RnpTZllvVDBMUHpIMlF2ZjV6VXhCV2FvS3lPOFhNRmJ5bms2dTQwcGR3?=
 =?utf-8?B?b0dnNm50eVBVUE9tN0lFT05ORVpnQ1pFREg0eGpLTSsrVGdLZXlFT3QrYmc5?=
 =?utf-8?B?d1lVSUFWekQ3ZzVTM01XWndzcGcxOER0cFFFSlplVTFTN3B0R2l3bkp3ZFRB?=
 =?utf-8?B?OWgxRTZRa0owRXFXK2doUlpBVWZlY0F6SUFYOVg4Ri9sSmZ4bjFGZjA1Q1NP?=
 =?utf-8?B?SHVxVmRKMUZyeHpQTzZhVG83ZDVpM0RBRlQ1VmZZd2laTTZGS0Znd2FkS0pt?=
 =?utf-8?B?OFZ4Tkt6NldxaW0rNi9yZFZRaE41bEUwOUxTY09vb0luUzVVS2gyOStleFZL?=
 =?utf-8?B?SlJCeVRyYUpIN0k0VVVHUElWYzRFaFYzUnRhc3IrYzJXdmprb2wybGpIYTlm?=
 =?utf-8?B?ZnlJdEY1ODNRWFpMb0hCK0xVYlNBaE5PSTRQcWg0TTVXeEZZUGgyWUJRRTlG?=
 =?utf-8?B?YTBTU3FrZG5DOW9kOS85bnp6WXNCK09wWXlQREVtWHpCUkluSGFTbGw5V3Z2?=
 =?utf-8?B?bEpTL1ZQbnBtWXJmN1JWQno2SmxtZDMrZFFtZ1JHTXo0U3ZPVnhNT2UvcGY2?=
 =?utf-8?B?cllYakZvM3RzTDM3aFljSmZLVlp5Q1drL255U1ByaW9HWjFjQzltZldxU255?=
 =?utf-8?B?cDdTcUlpN05PKy9HR1VzRVN5cGFRUDVxUUJ5bkFEdDU5c3VSYWh2cmkyYndX?=
 =?utf-8?B?enNUK05TVEJOVGxZU2c4WFFwZEoweWJKblRSdGNNdzNGL09uaGUwN0FzcFRq?=
 =?utf-8?B?dFF5amNiNENFTDJWbVJxenU3eStKSWg3R0gxM1dMeGlGbXZjZk9JS1hONW8w?=
 =?utf-8?B?enMvS3hKNW8rZUFPTElUTkNOWHBYTTUyZEhYTzlQMUh0WGlYZ3drSjVmamFp?=
 =?utf-8?B?NmdKVW5wK1hicmdQMWtmaE9XcjFWdzZxVi9xdHFOMktTaHFpenZveXBlcXRW?=
 =?utf-8?B?SjFkWjNjcGlXN2h1OUdVUnZRM3ZrS0tubFNJUnc2OVZCaXQ2ZGo3T1I1NGVN?=
 =?utf-8?B?Ym9mYWpMVGRBRHJnYXFrTm9UYUtLa0lqYm1kK2lHZnRKZEdheS9SQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0B646DFADFCA374190A8C7121E331B56@namprd15.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	l3iaAgrm3gzYts/yAW4451IRLjs86fFH4nN51evvLpn9UxNmrUPuw/Gb4h7vHtSz4+FAtLc7v1ovPomlo6w0iqIm+9OH3lFL+BdL+DiAKyO0wGh+PDrQekDETM1I2l5aceizCZ4kGyX3ys0ouP5Pl8hi8MLfV13GK4UM+uTjWZYYKRSrnuU5Epvch9ToeXiNChbec7E907rKBSXlv2wg8EElMTn8tRN+4YWVp7alh2PQgk2txSB2gTJ0ZYQoIDtVRbHpMsXyN9lr2M7FzGZSi1Aq86gBTKlLFBQ0pY5Td6wb7G+8UuHqkcB+b/li5qbY40QzrKW+LIphVb0Q+2eTcg==
X-OriginatorOrg: de.ibm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR15MB733677.namprd15.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43c85501-f980-46f2-d9ed-08df576d1fce
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:57:10.6161
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fcf67057-50c9-4ad4-98f3-ffca64add9e9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eFNbZyy7jcAYnOXLyhwnw8bQN2LzpQQiML7GT3XIdcj6EWazGY+4+5Sb6TI3570F5/CTw9TRveiXQrXRvaKkeLLHQTGCH6Hs/pn14Mvypkg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR15MB5231
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX4qRW0SP7aLiZ
 sTco9cGfNzJ3ilELqYBg4gyZbfnpGUv19z5Usa33s4qAdVedxt4s18SZAKKBe8DMGG37FXqYRZv
 s8XINcEfqMz2sWuYVWF7LrBzWCi5Qe0KyNYtOzfTg3mA1PYuYurtqLN0whoBSZwkYmwCgx1HK8Z
 h+1EDvzSg8UHwAmLhvLbxiOSUPscXqMSBbKbvMxIEwfDa6/MvGbiX4dZMPChqIDJb773K4saOCl
 kKao81uzHriQJNy1zgV0nm4GzzqUJlGCGTz2C/FTk1zojgZ8ewdW2nel/7sd3m53DXJZvG4EJ2X
 7TeCyvgI77uLkfc7ZZX6bSgm0BQ9t6bbkO45ElXcETOICUqUgKXsGRiuH7vnoHklN38YRRDlUdq
 oneFMWt4KKW9tjVUByS9kT9sWOdcwuFccdwbD9iQTENZDHcXiL3Q8xmMNqT2Kjl72o6CiH284Jl
 VYdmWtalwbw0GYPmMOg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1bc8f9 cx=c_pps
 a=YvyvOXr+GU2iduXSFDI6sw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=YYBMsjpC6OBpOkpX9BgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: GOxD6bQtTUPMYPzFkDwa6dCDTRTd0ft8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX4MleVN+6ueV8
 1idg3fqm1bBwc/P+kpA6mWjWlS7zCR1UPrDawqssU2O5w2VA4djr/NTuyvNqtwv7Vb7mhevPz4C
 CVpPC65JglwC3vUA7nzDtKix+NeeLC4=
X-Proofpoint-ORIG-GUID: GOxD6bQtTUPMYPzFkDwa6dCDTRTd0ft8
Subject: RE: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator
 driver
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

QXJuZCBCZXJnbWFubiA8YXJuZEBhcm5kYi5kZT4gd3JvdGU6Ck9uIFRodSwgRGVjIDEwLCAyMDI2
LCBhdCAxOToxNiwgUm9iaW4gTXVycGh5IHdyb3RlOgoKPiA+SXQgd291bGQgbm90IGhhdmUgYmVl
biBteSBmaXJzdCBndWVzcyB0aGF0IHlvdSBjYW4gb2ZmbG9hZCBlbm91Z2gKPiA+dXNlZnVsIAo+
ID53b3JrIGJlaGluZCBhIHNpbmdsZSBhdG9taWMgbWVtb3J5IG9wZXJhdGlvbiB3aXRob3V0IGJs
b2NraW5nIAo+ID5hc3luY2hyb25vdXMgZXhjZXB0aW9ucyBmb3IgYW4gdW5jb21mb3J0YWJseSBs
b25nIHRpbWUsIGJ1dCBvaCB3ZWxsLAo+ID5pbnRlcmVzdGluZyEKPgo+SWYgeW91IGFyZSBpbnRl
cmVzdGVkLCB5b3UgY2FuIHJlYWQgYWJvdXQgIlNwZWNpYWxpemVkLUZ1bmN0aW9uLUFzc2lzdAo+
SW5zdHJ1Y3Rpb25zIiBpbiBjaGFwdGVyIDI2IG9mIHRoZSAiei9BcmNoaXRlY3R1cmUgUHJpbmNp
cGxlcyBvZgo+T3BlcmF0aW9uIi4KClRoZSBrZXkgcG9pbnQgaGVyZSBpcyB0aGF0IHRoZSBhY2Nl
bGVyYXRvciBvcGVyYXRpb25zLCB3aGlsZQpzeW5jaHJvbm91cywgYXJlIGRlc2lnbmVkIHRvIGFs
bG93IGZvciBwYXJ0aWFsIGNvbXBsZXRpb24sCm1ha2luZyB0aGVtIGludGVycnVwdGlibGUgYW5k
IHJlc3RhcnRhYmxlIC0gYSBzaW1pbGFyIGNvbmNlcHQKYXMgd2l0aCBGRUFUX01PUFMuCgpUaGlz
IGFsbG93cyBoYW5kbGluZyBhc3luY2hyb25vdXMgZXhjZXB0aW9ucyBxdWlja2x5LCB3aGlsZQpz
dGlsbCBiZWluZyBhYmxlIHRvIHBlcmZvcm0gbGFyZ2UgYW1vdW50cyBvZiB3b3JrIGFzIGxvbmcg
YXMKbm8gZXhjZXB0aW9uIGlzIHBlbmRpbmcuCgpCeWUsClVscmljaAo=
