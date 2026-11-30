Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034303;
	b=mvxp8SBM5VXumFJAbqEXhQfjWegvw2WEuWQWiELr57zPvKiBxtso/uMwpbhj6lMdtIZd
	 XltG4MiF1+4i8JajwNWo6kM2XKQ4/sUOCTrBVWkK4s32pTyMWQxNoJ6YQvVjz19gr+bbr
	 +dYwCGGfxlVzEkBc+cJZblawJXUOYoSnuaFszEdRnJrzxNXo94DHFhiLY99uHzAYaxIrZ
	 JT5dMXbpnPcx77CifSPq+84Zou3u6m13A9R8DRlyTMP1w+h2faLoY9vDZIyGVSJ9/+ACO
	 +xdkkDgt19RLfJZW7psdav8s284elDirKoZmptpIR9gk5e+ifi3ZxD5Rl1AALOzWEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Adpx3kSb4O8ZgB49nQKJMt5KkspMzeV39/okCBng6z4=;
	b=wfEYSHp6pRERlV0oGTn4RRDOfa20fZg5keUJSQZjh0MImax0IlOHCVGyQuxqwP3Muxpr
	 N6aPbZ9NAnYh0y0Lxux0RFQbv55mbhzgSZqvFbjPR3O38REAUDR2lGAGOa8tSn13ynw1x
	 7RopFQ3crmMlL44Hch4N4z69T2xeznbPNMph5rSlrBQinOjR6evOymnKDirA4vLJgZQpc
	 2OkKuCHuuT5BjoMR+6eRLas295tC93C69xnTrKyTBbv5Dit4rio35N1SDGfvU4jBBJEaO
	 JlxUxec550QIvQ13WSWRyQMrZx/YIxsjc8OemMZX7T3PWjVp8Zs7gusNDtyCp9HtaiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aScL9PIN;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41FF606A329
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 10:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A41FF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aScL9PIN
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Yn7e2755884
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 10:25:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Adpx3k
	Sb4O8ZgB49nQKJMt5KkspMzeV39/okCBng6z4=; b=aScL9PINcvJIRs62m15x5e
	zDXRsx02xIcpe1kr1SQ1ASNOPuAxJFGojMNF8Xdp9hX+LKJWx23tOVZynnFVs5EK
	ecl6vluSkv4pds9tlRxY1BIqPy6jwMM6iPEM+nflRbshqizoDnsRDcR4/fm26+HY
	k9iTOuRkZSXyrHIFDlnShZFmawPcXsas4y4b4fJcP7X5G7amb9K8Hg3Kng6Tjp7A
	Hax37ioDe6vbYX0NQzmIZzvNrQVT/9wwDE54oWRam/1TOjbN/h/p3U7m86Ide6/o
	0wCHtzR00RpMQKkbQRaVklgSOzCFt427257xq7Fx0Ufm7bZP+dbztyTO4Of1DUDg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mck77d6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 10:25:01 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YINP3927112
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 10:25:00 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j899s4nnn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 10:25:00 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUAOxcY50790772
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 10:24:59 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F2AAB2004D
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 10:24:58 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E10442004B
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 10:24:58 +0000 (GMT)
Received: from [9.68.25.8] (unknown [9.68.25.8])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 10:24:58 +0000 (GMT)
Message-ID: <c43b8d9d-2b7d-4651-b330-1bd66ad6181d@linux.ibm.com>
Date: Mon, 30 Nov 2026 11:24:58 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 0/2] net/smc: do not reuse the DMB of a nocopy
 device
To: linux-s390@vger.kernel.org
References: <20261128-b4-disp-2c190c90-v3-0-c566f64196c8@proton.me>
Content-Language: en-US
From: Alexandra Winter <wintera@linux.ibm.com>
In-Reply-To: <20261128-b4-disp-2c190c90-v3-0-c566f64196c8@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX3UP2gU//l8ug
 Z3yJQpYExI4e+jxdVOc9OcQiSZc6HEdmqLjiKYVnJ7+jXSceuKUfUAHmrDRxHOS+1Jdsl0bkcuw
 1WcUlCCIaFRok2XooJ/efTxpj4bYK30=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0d4efd cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=9WyWEdbdckrw38T-oIAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX3Sm85rkaiUbu
 IDhnXRnMXsyMlLhoWji1cmm49WIRmRS5/t9IeVMQMCGMjDobOqqRv1xzcYziznGeHkHJhirYeop
 nZNOMLkEqvWxh6qWnZhLOD3zN4gfCRtjh2n5p0Jr8PHtey4kurwYTv4bCfDAk861vrdCGTZXMH2
 yarhUWinFAe6NlZVbfySltciPp9URF40vt0qre30lLU4kTJaHkVR2vMY7cN6YDa5cKzYwwRBMLS
 PyHvM2vzj1Zxo4XKdW+cdUBp+nb7pl8+ZyR7qBbXsxwhNKypvDGHBHvGh3rimk80KT0KVqUTueu
 RnurGryx0y+yrOtxW43fE0CpoA9wGj8m2BaMNgFsU8USY/127jMgRGACbZhdxhG3ho/OcwuzfNK
 CK/Lg+ZwFwlI7nM9cDxfs7klrr5C8W+285Zw0FmXLW4weusRCiZEMLSp5D09g8MrzRH79YxD9bF
 ldnQQNP7Ea4lWfKpDlA==
X-Proofpoint-GUID: JG-IH-UN5SzYAqQGAIZOPauIDKjlVtyi
X-Proofpoint-ORIG-GUID: JG-IH-UN5SzYAqQGAIZOPauIDKjlVtyi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300040



On 28.11.26 16:05, Bryam Vargas via B4 Relay wrote:
>  - No ISM paragraph in the cover: the series does not touch ISM.


Thanks for pointing out in your v2 reply that 2/2 is `about a DMB that
is not unregistered`. [1]
Looking at 2/2 I think it actually affects ISM connections as well. I
will comment on v3 2/2

Link:
https://lore.kernel.org/netdev/20261128151356.1410299-1-hexlabsecurity@proton.me/
[1]

