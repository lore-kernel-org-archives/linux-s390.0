Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231129;
	b=wxa55bc8sj7xSBH9wq+A+I2WIKLfGwg/9gN0wwKBWgstAN6oPfFFbOl4cumO19sC+qsP
	 550GXA6714EXR3/k4xt6ScjimrvUzmi9I5rywXXbDETuwUYDj/Y91cSMUCrWztvZwVsTR
	 NEKC5irnFdPcuFwfn92KhAZK0ELJl/8u0uWiOxp8U1AiXNtQ5Ko3zkeW7ftJMPNQnvMkR
	 jvKv8DV4GfKSim2sjry4VFVgcsP5EeKyQFz/pOmdAWIgNOcDBR86omKWyhF2n0q2/NaNv
	 8lFfdR97X9vTv9d0RVMq2NIpY1/CGPaWHT0fh04B83X3iIxEXtIt1NLXJVJOpgDXP8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231129;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=AXCf20LVtZwk2wuZ2Ln6IiioDAvK3oXR9hjgUdRITCU=;
	b=ZL8YvQErK2jBONoIrRMCTD+/C3VCg1udzGkuvzZp6mGbK6vmru+pGGJygZbEm1vfRfPi
	 3DoXWI7s8loBehwfzJGdCDNtsF+xpQmO+IosLlHi9LsgpPYbojNuH2POx8TjchDHiAFMH
	 h4twxryQez+iE9Lrqzo+IJRbqLdE8s2mGGdMOz9idgehXuKXeYXZYftgA6HpnsVqqgZDw
	 3kRbd0IxSTYYpoqvj6zp9eYabxR1R4v1sJzduB6U5XLiWtCg7z2U1IEHiPmNZgcbqHwzt
	 NEjwd3LVzf9+41x9utPHSYEbW3eLh4YVaMdJmaJGoDKZ8i+CRdTJW40w1ZLfiT/JX7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=NpawT+iZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.104
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020104.outbound.protection.outlook.com [52.101.196.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4533A606A322;
	Wed,  2 Dec 2026 17:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4533A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=NpawT+iZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P+I9JdKdxm/1vLsKPEHzpUEhXIoLXSPge5kgeJJ4/lWPj6hyYMQk0NbP9I0CwY6h6nccDUd3YeuosdRKBRcNQ3em9pBUFylQ6j5GZlLX8YJlbP2+sjzCCUmktZpq7PzhvyF8D6KERo0UAGMSb5i8/EaB+CdkMAEGOioeMPiLGfDAVq7TihjMwb8xN5tzVh7P4/Li2ChISNrdueahjt4TAe34beRbQa9sHN+5b81ahvfP9bFIHlYFVr1NY6xu7let+bFAjnvdHrufD69ATKyf55Is/inizi55UOEfxOui9255mrYdE1jDfRBHGzWTyq8BVag0pliFflV9zDjGA9fkzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AXCf20LVtZwk2wuZ2Ln6IiioDAvK3oXR9hjgUdRITCU=;
 b=vu/umAsO0GISF+1GHBOMjM4J9aaYoJemm6hfgyagt6hd/6kUOvXTW5ygJb7iFd92XDqHhcp/FnMZiRy0TNpvdj79FQMb1DXMWttqAL2GE259Dg7wdymc5m3mlmhQ4pRXkN9GTswqyA/npkgMFm81XSJKz3o6V1eOa5jW9OvVdeIDJX2RT0nRRxaK+411T/VvlbUNQq+hPxby8HE7bLnYmt7ChquMKsapYOetCjf1p6v+eQprKCJYUnFQupptdv0egTYlSj+B87hiEmqVMzdX44YVCROKa0F+1wk1xG617vcAKEHS8G2ti2wzPziqtxVLxzNPkog9+JZqjEnac1eOQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AXCf20LVtZwk2wuZ2Ln6IiioDAvK3oXR9hjgUdRITCU=;
 b=NpawT+iZMbPsME7Oe6Q+gLXXhzKYS/G0HjcKStPbvaBQEF/4KefW8BGklfuJbl7E7xJ34xkfngMzXJiE70uqK6NHtnzoMNKOPRl5OZjVtpfFIFOiFhKEBFEZIP6rNJv9sng9dISaSPPHL31ZYAdxGI/Yy/Eh67zQhh+fPX51SJE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:289::10)
 by LOAP265MB9031.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:493::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:05:25 +0000
Received: from LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM
 ([fe80::ebd6:df88:f3f2:ddb1]) by LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM
 ([fe80::ebd6:df88:f3f2:ddb1%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:05:24 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 17:05:23 +0000
Message-Id: <DNAESICFLPTB.1WNSVCP5H9PH1@garyguo.net>
Subject: Re: [PATCH v1 1/1] s390/rust: Use -Cforce-frame-pointers instead of
 -Ctarget-feature=+backchain
From: "Gary Guo" <gary@garyguo.net>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>, "Jan Polensky"
 <japo@linux.ibm.com>
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik"
 <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle"
 <svens@linux.ibm.com>, "Miguel Ojeda" <ojeda@kernel.org>,
 <linux-s390@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261202163721.2587240-1-japo@linux.ibm.com>
 <CANiq72mbU5Tkb9BW4W2UNa-aJR+W6R6w2Gj5vbsq_2it0JyVWQ@mail.gmail.com>
In-Reply-To: <CANiq72mbU5Tkb9BW4W2UNa-aJR+W6R6w2Gj5vbsq_2it0JyVWQ@mail.gmail.com>
X-ClientProxiedBy: LN2PEPF000202DD.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::59a) To LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:289::10)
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
X-MS-TrafficTypeDiagnostic: LO0P265MB6054:EE_|LOAP265MB9031:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c656e9f-40e0-4cdf-97ce-08df5096747f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|7416014|366016|1800799024|23010399003|4143699003|22082099003|18002099003|56012099006|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	GNSkY2AE+9TwJSRVfwzcf0PEIDRdCanPAfthysZAwxQM+sTP0U18NsclvezdaWtmwy3FCl1L6rpV8QksQxzMR9FI5cgTs/lFXpeWawdtt90ohROgGNE0KCfSE3kFXaCE0j+Zg5zZaAB3CZoI50bnRRYcvhW388rXAbJyiM2dfRAqoC1P7FNam6vDoeqcUqIg6apGwFphB1SdKkQK2B7fgEbt7CCTvH5zed+4e7M+Qfu83z8HORDYn7s/DZ6lLEAb3rkSL1Akxk/FZEDx2YoBMj2cXVqH3NO1fHfVaaNahuZhNQmD2eekiDK/yfu2wfH4rD0KSKK83yT6bwIXB60SAnvsh1pf1d63TS+/HvbKgihzncKylGldxodpAdZCN/jyGoSvm7rM6A3h3VLVrrKJUiRUjuuMRlN0mi57+eyhRmT9XZ16GoA3WhFOuSN4sLNgxtHiGAtLx0dfbBJFLOR2CUCBNm4AszFrT36p7/Wdf1VImgzNoWwjVMChgwXTj5nq5T0upBpGAGbX9xROIO6YZpdpAv9fOfKcnyGQ0kqgcgfcQOv0pIDjaxfVwb4Zvhz1h4eBniG0wr+a4JQExwOz/kkBlfvI4R15rqNvhSvdIeG4zLzTMO8MDxI7NwtTw6wclLrrCCfptTmXQW3zuOSMUlF9ESdkMa2eER+kwu+RXEU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(7416014)(366016)(1800799024)(23010399003)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YllrV1E5aHM3OTJXTkNtUWk2ODBLektoTENEUTM0bUR1Wks2RHB0VmV3amlH?=
 =?utf-8?B?N21LRXQvUjdlbjM5ZGVDeEVCM0Q3aVRoMWFZQTZvd1AwWDFLaXJwc2VOQlVp?=
 =?utf-8?B?VEpxWDd1NC9rM2I1YkJ1RFR0MUZ0cVVueDYrT1o2a1pteEo3Vm1MT1NRZElx?=
 =?utf-8?B?Y3FyQkhXYXFTTDB6a2FsV3dKLyt6dnFKcUM2NzFHQ0M1ODljSi9YR1FRUlBz?=
 =?utf-8?B?NzdYZG5KRVQzZml2WjYzMlkxMDZTYjU1UjF6SUNET0pNRWxyWHk1d05wdWZG?=
 =?utf-8?B?d0hKem9oMThabS9YVC9vYm9xUVI2Syt3WFFtQXpDdTZ6eUxBNm4wWDd5MzlM?=
 =?utf-8?B?eU1DSCtaelFsTjgraEE4MW5IZnU2TDI0bEZxTVJTWnVYUURwSURablYwd3RC?=
 =?utf-8?B?eU5mQW1JNXlDZ21yVWtDWlJ5eW1wWHZwQzJjZElqV3VRZVJ1d1p1KzlZb2Jl?=
 =?utf-8?B?a2VYVG1uSWZrdGU5UldjRVV2MVdKWGloSU55eFFVSlVIa1NmK05YRlpKYVhR?=
 =?utf-8?B?aEJjZ2krM3liZlArN0ZwV01xcmZxNHBpVWdrUWh2NzJsVFl0dmRUZlR4YmNH?=
 =?utf-8?B?andDOUFWdG5NbFV1WVpjRFBGZE5XaTNqNytvTnFoTXM3ajJNVXNZazB2SjF5?=
 =?utf-8?B?NDlMamNIV1I1c0xYMkRvYktKQ1VBb21Ed3QxRWVhaVUyMmF4dnNlSThyS051?=
 =?utf-8?B?QWZlaDB6MGp4aXB1ZFNJZDR3Vnp2QnRpWHU2ZkZTWWVqUFpBMi8wMFdpaHpo?=
 =?utf-8?B?ekpQMDVWeGM5R1VCTGFMejJua0JzRUpiYjk1Uk1sd3FGd0hDVW8yL3o2ZDgy?=
 =?utf-8?B?Ymh3NVJ5cUdDNHNYZjV6Sllrb0xiTGZPS3hUK2lLdFBhd2xIWVFUeWN0cTJF?=
 =?utf-8?B?blBMSUtpTm9FTFNwMm05VTJoWDNRK3dYUFA0WWNWeDBpRUJZT1FicEtVQ0oz?=
 =?utf-8?B?TElJSUxRZHdJZ3FOYUIrVnpRVlIwNUFZR08yT0xMVVNiL0ZjeVdwMGF0QXBv?=
 =?utf-8?B?eDhWeVR5VklmTkpkT2xRc0o1QThMU1FUQXhXbkJLSTNQVW5BSVZJL3JsbHVI?=
 =?utf-8?B?a1RKcE44WEtFcVlaLzlCUEhWaU5nMHVaSDR2aUtDUllpcnRGUDdyQWVHK2NY?=
 =?utf-8?B?dFg5Z0xwQ3puU1R6UU41YWh4ZS9kbi95WTlWT0xUdDA0Qkl0cU9XZGVkaDJX?=
 =?utf-8?B?cEd1OW9kTnJ0QXgxZE53N1hWcFVUS3FVd1RjQUV2NFcyRUpYeGdjUVAwZHow?=
 =?utf-8?B?SnIzZ3RCb2JNQnM3MHJwOHF4azNoMGFVQzhrdk9NZFpjTjg2QitJbS91eGpO?=
 =?utf-8?B?dHc5RVdWYWIzV0xiNlpGYkUxU1p6aHlZc3VTbmZtOVMxS1NIb2FkSW1oVXZ3?=
 =?utf-8?B?NWZTQzNzMlRPVDRjQ3ZyLy9tYWRHeTlNblRKUHFuRmMyMGJaU3o1UHFxS0Ji?=
 =?utf-8?B?Y3VSL25xOWVlZGk5dTkrdGpwSVV6Z0s2cVBXZ0paT1ZMeXE5YUVZQ3d3ZEFk?=
 =?utf-8?B?RWpSclFVZG5vKzU1bDVCSytUejRCQkNUUWdZYzN5d1JwMXVJeG5QVm1lc2Vi?=
 =?utf-8?B?SGUrcVFOSVBOcTAraGs0bFcxRE5VMzRkUU8wbDVRQ2NvM1c0OUZjM01Dd0th?=
 =?utf-8?B?RlZYajZIWkpjakZYR2RMLzB1aWhFMmVEZE5ZZjUwdWFucW1OWGRTcFUzYVFi?=
 =?utf-8?B?Yzdmc0JJUEJjeGkvcWFLb3poYmU5OWd0Um9DZUNxK0Z5NkFsd05yMEFMOEJ2?=
 =?utf-8?B?cHhua1o4UHkrZXBNQzM0eEVvZmg3cHhMU3NxZndrcWY0S3NVOWlWRWNPN0JY?=
 =?utf-8?B?dUpFVkozUElzM3h1bGlrc3R4eHlzQ1E5UmZ6dStVUUhhY1hvQUhUUUwraEp3?=
 =?utf-8?B?eDN6bFZRWmRIOGRZWVQrSGFZY1VKRW81Rm90NERkenpYYjZPY0IvY09VZ0hw?=
 =?utf-8?B?S256cU5lTHhpMmp1eFU2L0tyZFZWQlkyTFZNNnJkdml5V2ZySVNqbnhtZGRs?=
 =?utf-8?B?RzVRUjRJUnQ4Nkljc2pBYk1Ob3Z3MTJlRmw0WVk3Qi9mNS9yTkxiYWs3OEVr?=
 =?utf-8?B?TFVxQ29QS0p5dlFWS3Z4RkhoVHQ3ak85YjJjOGlIeFBIaGRiZ0lTZmV0NjNG?=
 =?utf-8?B?UFFYdmRmNVNhTGI2SUQ4RC9hTTlUZGYzR296NjI1TEIzMktLbzMrRVEzazlr?=
 =?utf-8?B?Zlp0bzNwWXNxMitoRnNKdFNYY1JQUFl3bTZTajRWbUI3bC9PRWU1eFBxM20y?=
 =?utf-8?B?eWpPWDNQbmZrL1RmK3IrTURWTjcwWWJldG8wWjkwMzJCWW9XL3VBTVAzbnhH?=
 =?utf-8?B?UHZpT3FPT2JadVdTYlRmNjB1Wm0zNjdLazlVa20wRFlQY1JsU2lQUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c656e9f-40e0-4cdf-97ce-08df5096747f
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:05:24.6575
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pXVwlZ9+iA1DNKuCrbgOKu6CV8jcGlWfuCKr9uulYAawCqda76wxjZ4E7CEcAKqobLabJ7/eAWvqV/uktyEx0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOAP265MB9031

On Wed Dec 2, 2026 at 4:48 PM GMT, Miguel Ojeda wrote:
> On Wed, Dec 2, 2026 at 5:37=E2=80=AFPM Jan Polensky <japo@linux.ibm.com> =
wrote:
>>
>> Newer rustc releases reject -Ctarget-feature=3D+backchain on s390x with
>>
>>   error: target feature `backchain` cannot be enabled with
>>   `-Ctarget-feature`: use `-Cforce-frame-pointers` compiler flag instead
>>
>> On s390x, -Cforce-frame-pointers now enables the "backchain" LLVM functi=
on
>> attribute instead of the generic "frame-pointer" attribute.
>
> But it didn't before, no? So what about older versions?
>
> i.e. should we switch based on the version like we do often with these fl=
ags?

Or switch on probe so that as long as `-Ctarget-feature=3D+backchain` is ac=
cepted
then still pass it.

We can unconditionally enable -Cforce-frame-pointers.

Best,
Gary

