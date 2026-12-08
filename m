Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742773;
	b=wW5R1Ow2TWFCkHvsxk2Fx2WMabi5PbiOmkYgNFB3QpYWrxRQ2SdXrwOtnO0vYZE8iXBH
	 +TDnFdxAfBP3y1ypeohj/jV7yQjKAAuGh1YGjzYmHKfAb1T+HH/44Zc/mb9ts3YlEKJmN
	 kbuIqD5H3LccuY572dgOXbc1EeiclHKJLpvvDMsXbiNrIVyjOJkrxDMl2YyLacabtXi36
	 /l9wKy0fh2hpfOI+KruZknfzeH4DjP0mlxwSrQxVjFOEduiJDbBsw+m5BpQnAJJDTKhxd
	 wY93dUc5yGtNtrMRHma2GMeIqJ3EGA/L9A9QiAcB60h2HXHNoZ0Yjy577+xFUCD8QBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bwIU/Bj33s0zHYMf8JjI1ByYK05v0sIrhn56HBANEJw=;
	b=t26S4dLI8LOrPpyEgJ+uf9AD3qyQU6mRUHJ1OT+x5EE3CZ2iS+vDnI19CMqqeUPB6vJ3
	 9I+UhaxmSXaYWVstK38nMoFYsfc+mpBM54Nw5MdPN3DPOMpBjfeHB6koWAKPrDMkXUSOZ
	 d1NJPioHBGnE9GFOH8HPSs+dhhqMkDU//Y73CaJWjLxGG9SuJUyP6mFcPV3eWIDSloOnk
	 XnVUsbv9meQ0FalwBjkngqq/2E5Fo7IyUP9/XYltWadFRPUS6amf4JWIO4hucPJzUtLKA
	 R+hYWpn8Bm1UV//vUPfIH1O2CGcyowNjH5eVLtsqEVteuvFa/SFKEq0MhJuScfGcTBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MXd98lhV;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5093C606A681;
	Tue,  8 Dec 2026 15:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5093C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MXd98lhV
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F07ru1304079;
	Tue, 8 Dec 2026 15:12:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=bwIU/B
	j33s0zHYMf8JjI1ByYK05v0sIrhn56HBANEJw=; b=MXd98lhVymL5k+oHVGYTCK
	TP4XI1PuuCHqBUKKn1EbVcqU4h73Ev4fHlLnRDvQC6nazyNaMZ4cbAN/af+c5Qg/
	p32lG2wyjrZ03cK87iJFCZcURjlxYehWhfAiN6BS8GNlV6ItQyKm0Uhn5C4dM3EE
	mgob3ai8bzOfn1MEXABlenbaB8UgUbLdprrEbT15+qW/aXK1IIRYBqgZ9uu1ZeEa
	285unytI8jqZwcSzw4O3/2RdAFMIJXUreZMPC9EaTtdYDwg7WtAd0xjoFptC5FFu
	tA45/FYyL1SBL6TwWwaJFr/qMZDZ5USS+KmkHobdmag8RJI9zne6IQkWAAjHHLUw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca436sge-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:12:51 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnNPl1190645;
	Tue, 8 Dec 2026 15:12:50 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeharys-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:12:50 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8FCneO8716924
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:12:49 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 11F745805D;
	Tue,  8 Dec 2026 15:12:49 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0E92258058;
	Tue,  8 Dec 2026 15:12:47 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:12:46 +0000 (GMT)
Message-ID: <9f008aec-3dfe-4144-a180-d9f4572521cc@linux.ibm.com>
Date: Tue, 8 Dec 2026 16:12:45 +0100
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
Subject: Re: [PATCH v2] s390/nmi: Do not forward service-processor damage to
 guests
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>
References: <20261208141559.31092-1-borntraeger@linux.ibm.com>
 <20261208145055.15006D90-hca@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261208145055.15006D90-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfXxTouIGljOsE0
 cWO/cR/MBneDzHcMTLawxKfOgjtEbDz76sHGKsvt5VJls3iqLJx9FGjaOJfqrV8AJBiQue307xv
 GU4zedxx1/Yy1CUMyFyX4V+WozJ3jmuL0NRhy51nBvKU8sQK0jmppJqdmAF+c4VOd5mMoWvqVt9
 fa56JDoirWIKOFIFhdDE8rO8k+8/kR0Z0a6drCpgBcHADT4tpqzn1adgHjT+oZEAbJjHTESs723
 aBehaxjuFzOTG4cemnER4uyVnsAIeoplu0QTbKWLvEsUgqd31MGVrRLDTCx0NcUbdM+VxsXDmYL
 7BKxRNusUas39ZkOE2NMVy341y9LRd0uTD/RyLT5WyX+gYK+fgG2Ytk6We1pZKgBNSD7dfy5Eri
 uvK7GDnReTk242PNPLzqLRg+ATwW7dk9KQ9n8lu4HabcZxsVndqoFBmBCjK9WfYZQPFUpvlAeLI
 OkwBHH55+iq9qjoUm+g==
X-Proofpoint-GUID: Uj5vRbVNBAJmAa70CA7ix6D6lPG4tVd0
X-Proofpoint-ORIG-GUID: Uj5vRbVNBAJmAa70CA7ix6D6lPG4tVd0
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b181e73 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=AtwklfWWEFe0-HWya2YA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfXz5M9RealR4cp
 VtlOFRV/+b1spcfKub+YBa5pBFlrZNJYsNUXP5J+eFaRRzJRbYdClBxPeOw+XIeU7Eldt1MWvjr
 vJGojuWm2tT1GgJHUUDiCYbp7Pc1+dc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052


Am 08.12.26 um 15:50 schrieb Heiko Carstens:
> On Tue, Dec 08, 2026 at 03:15:59PM +0100, Christian Borntraeger wrote:
>> Service-processor damage (SP, bit 10) can be made pending at all CPUs in
>> the configuration and refers to the machine's service processor. A guest
>> cannot do anything useful with that.
>>
>> While at it, update the comment so that it also lists channel-subsystem
>> damage and move the comment closer to the definition.
>>
>> Reviewed-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
>> Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
>> ---
>>   arch/s390/include/asm/nmi.h | 9 ++++++++-
>>   arch/s390/kernel/nmi.c      | 6 +-----
>>   2 files changed, 9 insertions(+), 6 deletions(-)
> 
> Acked-by: Heiko Carstens <hca@linux.ibm.com>

This will collide with the machine check work from Andreas. I guess it makes sense to
take this via the kvms390 tree.
