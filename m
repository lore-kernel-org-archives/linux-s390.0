Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392264;
	b=Oh8bUdhwKE3isMM4ZIRERHt7MAP+ZtrnGg+Wh7XDpzcA2920yamZAbyqsVwdSM9MQGMm
	 Ey/DNDAYLFkVbZYz07oy+kCITSSuUPuhvQK1aMIYCleAX+sGLVkZpc0aj9E1rGlVrbhHX
	 wcgrdQ+xclZNK2OJmGjv42VCyvEEQYJPnAt0Jxz2kUpUBHLfD8rSOzsPFaIJysvoLXbuQ
	 XL9U7nLoJrJyStOdy75aS3g62oQjScc8EoKTPHqmxWRkh3qhUoCu6DyIHlzYBOzD/JgX6
	 0k2v+jz06QEcvd0TGoZuCZhVGPu0w8Sr/jfObxVDfCmwxGEGFtRmY3YzNAVq8KeDLAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+cQ/xKintnkDIy8F/okQ3lNQVzl4ivSWueRMSfenuL8=;
	b=AS58vNDItOERUyz53Wfqhf4vGPISiNlaHbVvkt7wBRHtuElaN+mjU9GsxI2fTBQ/vl6G
	 +v+G9rgQ5X1H2JmWo0sLddn3JGa4dG31l76xtP9rXqixFpY0oLAcQ4y3PQBXTkEMKsT1u
	 /saxe7cD8x3Y98qnmF6dXQ7zKuYtkBipSp1qqGb19zEUaf4Zue9riJVfT83tBXyLkA+oS
	 M+f7Hd28wDmUDi6CyVax78jDRaiT6YMNZe7/w4cw8l+wKZ/Hqkp/ShvCfYZRdNMAPXxF7
	 0Tjta/i4lPqcXHhwcDI+n4e2Wyt5bCI8cVhSLgbTJT0Gy36HaVxeszKniLJo37yol9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kd9fK4Ac;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08247606A322;
	Fri,  4 Dec 2026 13:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08247606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kd9fK4Ac
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYnaH367059;
	Fri, 4 Dec 2026 13:50:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+cQ/xK
	intnkDIy8F/okQ3lNQVzl4ivSWueRMSfenuL8=; b=kd9fK4Ac7KMNhWSUTiykWO
	jRfogc5P3Jel63sxYubVnkKLu4BEWtlB5DHRNQDvyCK34lqYh2dK/gU/nXEbvlE6
	LnEnyxE3+arHD18VibfOm6p2Bwo7CuzK2iXQn1icQjPqRsex+g8ooxmaVRhTvCSM
	yiDp+fAilUwryEtmv49omB0jpCfbo1FZQUu6Pv3eO7Y+LBjAD+dzKJcCL4P/cphG
	pasdMPyJRC5KpPstTjYMMiOP6byEOuoXfpMoktbi1Q6m340NsZRjD4q7bU8qDUDQ
	0bomWKlIr9GEOl893rdo5W4D11RVy4Ay7j0l5UTuiuhaKfp2upr4/hVouFt8mfcw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgct3t4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 13:50:56 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJVad890272;
	Fri, 4 Dec 2026 13:50:55 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9trnx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 13:50:55 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4DoqEA48693504
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 13:50:52 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E902220043;
	Fri,  4 Dec 2026 13:50:51 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 98C2820040;
	Fri,  4 Dec 2026 13:50:51 +0000 (GMT)
Received: from [9.87.141.67] (unknown [9.87.141.67])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 13:50:51 +0000 (GMT)
Message-ID: <83b2ae51-f59b-42a4-9bd7-c5f6aefb90ff@linux.ibm.com>
Date: Fri, 4 Dec 2026 14:50:51 +0100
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
Subject: Re: [PATCH 0/2] KVM: s390: fix longstanding s390 debug feature bug
To: Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>
References: <20261204091131.150681-1-borntraeger@linux.ibm.com>
 <20261204134927.06e4013f@p-imbrenda>
 <6a2f1a6b-2b4b-401d-8f1e-83ca6341da81@linux.ibm.com>
 <axK8odywEmjnAzk6@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
Content-Language: en-US
From: Janosch Frank <frankja@linux.ibm.com>
Autocrypt: addr=frankja@linux.ibm.com; keydata=
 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
In-Reply-To: <axK8odywEmjnAzk6@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: c5GIyDVLvlsNgjfeTu1CSzPweN3wPsU0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NCBTYWx0ZWRfX7NiwkmZiOgem
 C3VwsSoAJXrNe3ksle8mLnUXaPU3tRHOLPls8X6ev7LAXAbJgOG3N2Y5Vm0LtxeZkaxdCrKB9cp
 UoW9JASm31P8vNaPob0wAzDre1LDeXFPsQ/rue+1eA47C8zS2dOr6N/Zo/z8xAHLervhTkxNAFI
 hOqraSwdztovWagDzKUEeqVBIJDyWd1/9aAj6cypTTaAFkueBBCxjqiUYcXg4/yt4Np9V+YSrrJ
 T5D+M3RltBdUOgph/JQS3PZvuOGfR5tRtK4XfPpsExvUkoCfEzR+B0BWX65BFeVZ4KMO8l/jxq+
 9fn/kLj2t4WTNB6W4TpI9XDTBkK7RhYXTXWKYExM8vn7nM/heJPHzgMT8zhrJOiYpgf8ZLv1M4a
 +wgepwQnUHyEqwS3D1aoTNoiBX6y7PDHscU2KJpdqHsCc4gcAHeWnCNxYvS0IwJiVNLsuABaBAG
 5vo9x5B2d30MkQvvAIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NCBTYWx0ZWRfXyYVGda6a99xU
 f/qWQpc9brjhNwm1eRHjSlIqkOnJJv22svA1lcJy5MmF08Fxh/Qkv+cb58ce9xBLQqFcCyFpvUl
 MdYh4cG58pEPrLfCHcf5Y8InkBGL9AE=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b12c540 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=eeHnmbCmIF-bEHx9eE4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: c5GIyDVLvlsNgjfeTu1CSzPweN3wPsU0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040054

On 12/4/26 2:22 PM, Andreas Grapentin wrote:
> On Dec 04 26, Christian Borntraeger wrote:
>>
>>
>> Am 04.12.26 um 13:49 schrieb Claudio Imbrenda:
>>> On Fri,  4 Dec 2026 10:11:29 +0100
>>> Christian Borntraeger <borntraeger@linux.ibm.com> wrote:
>>>
>>>> There is a longstanding bug in s390 kvm that was already fixed by
>>>> the arm on s390 variant.
>>>>
>>>> If a process creates 2 VMs the s390 debug feature does not work:
>>>> 	debugfs: 'kvm-<pid>' already exists in 's390dbf'
>>>> Fix this for s390 and change the arm64 variant to match the numbering.
>>>>
>>>> Christian Borntraeger (2):
>>>>     KVM: s390: Use a unique s390dbf name per VM
>>>>     KVM: s390: arm64: Use a sequence number in the s390dbf name
>>>>
>>>>    arch/s390/kvm/arm64/arm.c | 3 ++-
>>>>    arch/s390/kvm/s390/s390.c | 6 ++++--
>>>>    2 files changed, 6 insertions(+), 3 deletions(-)
>>>>
>>>
>>> I don't like that the counters are global, and not per-pid. Apart from
>>> the fact that it doesn't look nice, it also means that it can overflow
>>> "easily" (think of a system that spawns lots of very short lived
>>> micro-vms all the time).
>>>
>>> can you make it an atomic64_t? (and then also increase the size of the
>>> buffer). That way still won't look nice, but at least we can
>>> exclude overflows.
>>>
>>> otherwise make the counter per-pid, but that sounds unnecessarily
>>> complicated.
>>
>> agreed. Lets improve that.
>> I also dont think the s390/arm variant (getrandom) is ideal.
>> The fd number would be ideal but not available. Let me have a look.
> 
> Two ideas that come to mind:
> 
> Assuming the case that a process spawns multiple VMs that attempt to
> create colliding debugfs endpoints is a rare exception, then you could
> add a slow path that queries existing entries in the debugfs and
> increments until it finds a "free" spot.
> 
> Alternatively, you could encode (a hash of) the address of struct kvm
> into the node name. The tuple of pid and struct kvm address should avoid
> virtually all of the possible collisions.
> 
If they try to do that then they deserve the error return code that we 
send them back when the names collide... This is not about safety.

We need to make sure that a legitimate user won't receive the error.
Not sure why anyone would need 64 bits worth of VMs in a single pid though.
