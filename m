Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389698;
	b=dFrya1++vmq2uOMkkYqdcZJdtLjicruYl2SPvE8qTrL0rdE6zPAOtDuhFTnJVIQAn35P
	 MaFIZqPyW8maDpl5VauVq+SM4AnulfFrlr+LFx9ARM1FMVoQkUZjg7p3Npa1X3b+j9vMg
	 JduiyPEWpUDSvLo5T2WeysgRoRyIF9b2De0N8hWpOLqM1qPRGr/NeP4y9vz5koVZzGOBq
	 cRXG16wDagREJ1Wnpy74Ies6th2Ee1XbqvpjIM2sfHgwCcY08oPPBe3zh2Th7lry+iipr
	 gvA3o4KE42aUOe3BEHuV21zxlmpR09e4uVoisqjfkeQT4akf/FSB3jDy5JK/8oK6ltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IIHf8FtBZEymPprgnNmCJ0txk/ysgSGxtpg9BEl6CLE=;
	b=Z7Q2z0Q3rxHi19w4FAA1UfHWC5z4p78pRmN7h6KV4xkEf54bmGAAdkmTkCRcOAHJM1BQ
	 hfEK+6kPn6tCcNkUfxlzDmkiLaMGp18Uh9SCG5bnVY0/gbznRJphaeOB/yoiv7ti1hkJ5
	 lQN/isYfO9h9SI9i9YoTlNsU3g7ckqfmsH7z1YuaW3UF7r3F+ch7FH3B9kO65gCoDZjPU
	 9fCdRPwi4HIUihZ1DvJgs33uD5ajkjTClQ/IZoYumzEy8AJSTZnX1mmiO6ntjBiNf0QpP
	 5E1ZNx+9/yjmYw3ubIr/7S1rajfYpLa0OZwbiI36kvHmphl8BLmLrXtRkodQekZNL5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HjFs0qsQ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E727606A322;
	Fri,  4 Dec 2026 13:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E727606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HjFs0qsQ
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYaLN366787;
	Fri, 4 Dec 2026 13:08:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=IIHf8F
	tBZEymPprgnNmCJ0txk/ysgSGxtpg9BEl6CLE=; b=HjFs0qsQ4R4f9gl0x9LbXE
	yuhCP0rzmtWdXUrpcBkIPGXOk0W1pf2OajbCKzpmqhyWe+GvNipcu/6V61qYqmiW
	+yTg/4626V7ZK1Pbj4uQKKPr3BgGgSjC6FSdE8mKg45dRCYi2wWzotK9LfjNqjyd
	fsPRPPEI/B+MsUDMtUIdzBKr7+gMaqgBb2GL+L/uAdjQhlaSrOoUhNguplVQ6KvU
	pM93n7oPfWP+2CFUhIqpsO8rJxmlLkjSCPmTzD84eQzBNRW+w2Y5k9wG1eaGqHq3
	2sCd03djf6wV4y2vu4sjvlAh3rdgje27ra4/hdNE2MRwpq9Hl0n5ocv02bNBuk+g
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgcsrdr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 13:08:14 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJJ5x1936687;
	Fri, 4 Dec 2026 13:08:14 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1ngk2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 13:08:14 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4D8A8v51904800
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 13:08:10 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3881520040;
	Fri,  4 Dec 2026 13:08:10 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DE93520043;
	Fri,  4 Dec 2026 13:08:09 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 13:08:09 +0000 (GMT)
Message-ID: <6a2f1a6b-2b4b-401d-8f1e-83ca6341da81@linux.ibm.com>
Date: Fri, 4 Dec 2026 14:08:09 +0100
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
To: Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: Janosch Frank <frankja@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>
References: <20261204091131.150681-1-borntraeger@linux.ibm.com>
 <20261204134927.06e4013f@p-imbrenda>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261204134927.06e4013f@p-imbrenda>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: OV0Mdh_9Tpx0OBd2yObXoEKbN7v7MkmC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX8VeXWTJkggJD
 FEYw/MIqREMRQtFUEtkbtu/dbXKDAqnHtAaMTAZjPYQrr7fGMxApjRW4ETaJv9hFzX71K0C1RNK
 4yQPypFSBba676b9jPdNUvUHa78SQp/AD03zQgPUGmMIL+E1hx658EowNKtjTQZKRPbE5Sf7L3d
 oRgPKBzGK9id1UPp9CTZ7vCGZYUEun108Fg0ck569XfqamxGPhf/VLdYeMQMTSSgu4KKPBQpQCP
 ToB+tbfeQQrtlw3eKWY6dfx6hGZzxWKoMyUnaCbxy7WsZaXXrGBP5Up7HDH3asBLB2p+555pdvc
 1P54wHelaflMwQ2V6O5G7P36LJrnVeN5dQrfnRaGKkyja5+sI0ux1bimi9BRijG59reiyfsOASt
 BEl+rW+cgMSioGpU8IEXCoCnYP5uNH/u55ScAqAaJ+l7XQkjj8F20gBtSCMHwiHj2frucJbZhdh
 hpb+2rauGzfUVf+NR4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX+mCvesy98EYP
 2RYpBxONB4gP02R2QXZXUIcxfoRPtr5CzbrQlcWaViRQTWskHUJ/n95MLVlW/zBzVmWrZoSUNCm
 V8Eqjo0ya9FZgu3AEpMTdMOe6lFLE8s=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b12bb3e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=iCZM7eRDGPf_3oN6tEwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: OV0Mdh_9Tpx0OBd2yObXoEKbN7v7MkmC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040052



Am 04.12.26 um 13:49 schrieb Claudio Imbrenda:
> On Fri,  4 Dec 2026 10:11:29 +0100
> Christian Borntraeger <borntraeger@linux.ibm.com> wrote:
> 
>> There is a longstanding bug in s390 kvm that was already fixed by
>> the arm on s390 variant.
>>
>> If a process creates 2 VMs the s390 debug feature does not work:
>> 	debugfs: 'kvm-<pid>' already exists in 's390dbf'
>> Fix this for s390 and change the arm64 variant to match the numbering.
>>
>> Christian Borntraeger (2):
>>    KVM: s390: Use a unique s390dbf name per VM
>>    KVM: s390: arm64: Use a sequence number in the s390dbf name
>>
>>   arch/s390/kvm/arm64/arm.c | 3 ++-
>>   arch/s390/kvm/s390/s390.c | 6 ++++--
>>   2 files changed, 6 insertions(+), 3 deletions(-)
>>
> 
> I don't like that the counters are global, and not per-pid. Apart from
> the fact that it doesn't look nice, it also means that it can overflow
> "easily" (think of a system that spawns lots of very short lived
> micro-vms all the time).
> 
> can you make it an atomic64_t? (and then also increase the size of the
> buffer). That way still won't look nice, but at least we can
> exclude overflows.
> 
> otherwise make the counter per-pid, but that sounds unnecessarily
> complicated.

agreed. Lets improve that.
I also dont think the s390/arm variant (getrandom) is ideal.
The fd number would be ideal but not available. Let me have a look.


