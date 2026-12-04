Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393786;
	b=PQ9E1udLtzz51+h69OjHgGD8dYNbE/ez+dxFkqHhT7vAKgK4G+YV7nu0j0xkJ4OlOyL4
	 2yFiJes+O7odTfnrDmmeG+25pwE4RltwVjUfWzKXHMd2Zyad3sxZHx3TdmYrHbOz6xt30
	 ns/ddIaZ/s16ObJwq4LxAbvkU7DCZRsMwuxJ3PQLNFad53gw25MPYM9wd9P5Yih3lGy9E
	 W3YNA3ro7NwzJuFWB0K+6p3xT5RdX9FK82h+XNu1jkYRW7vBHCubgfdY/aguuRgiX5N0L
	 IDBcrMqROxSjaFsC82fzzfgiBY9nO7aFk3CrQB73KYyJAKCpSIEouy1nGb94j+moHIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MoskJ3/3xZ0vElvlqAb6PUYNsYoFoPFCZG5BYBP+nFY=;
	b=ZkZmLW4VF19XbUje0M0kw2VMhCKLCS88GIbdOhtR+DHvLJ8O4rf39ZgB4bYxTtR/ROdi
	 WntUa4JzWds37CPZ2yomcdeyXyz8Bfw/s+/xmMgVroeO4JKAteotYYf3RgJ/j5gNq7EHa
	 3tcAyi+tD6ZdOaABQlrBPkGxWXffemkzKtX/tdpJ19rBKrBljhSYFgmcUDnKsTYwTWHHQ
	 i8ZeOZb84rk4Yp0i+1mfjgep5FEjChg8n4c3qQuSwoFNzsVacudci6ex68xBRmp4LKqg0
	 9pXJDbvEypQcdSTSCjONmALSD72pTwa4mTbAh/0QSlDN+ZXTHdnCaOrhYqEUiEs17Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UImCzTh9;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AFD606A32D;
	Fri,  4 Dec 2026 14:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90AFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UImCzTh9
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYaAf2008461;
	Fri, 4 Dec 2026 14:16:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MoskJ3
	/3xZ0vElvlqAb6PUYNsYoFoPFCZG5BYBP+nFY=; b=UImCzTh9r0m58giaHDjCfh
	frsTw85GhqtCH6m44MZWcCDr8WnRZWCunLlrqlv7xLtRVbApp8TnSHbyydresJbG
	oC/yIiQzi+U0eCiL+9LA1wv6iRMn4uDHWoE7HnpdRhXJiZZr7RyiySigO2HECjgw
	LUemO9T+Xu2k1UyiGfMK1hMTmkCb+CHhz6Bl/FBUS6o3f53it22LaqYUeIJGMpiI
	rjAtLqS+jK/p+6BTN8040SYgRaVb3FXBWgfqESv3zPlMd1uFe/Oc5hZiqzAfQgFK
	rq2JdyBQ2hoTZXMMR3rLjG1SEnarYPwF6s1YFp0YWZLiA1vu4svAnpyl6Njaq77Q
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqget7js-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:16:23 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJJeN1936692;
	Fri, 4 Dec 2026 14:16:22 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1nwnc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:16:22 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4EGLnp29032986
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:16:22 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D392558051;
	Fri,  4 Dec 2026 14:16:21 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 476A95805C;
	Fri,  4 Dec 2026 14:16:19 +0000 (GMT)
Received: from p-imbrenda (unknown [9.68.31.243])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 14:16:19 +0000 (GMT)
Date: Fri, 4 Dec 2026 15:16:16 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>
Cc: Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger
 <borntraeger@linux.ibm.com>,
        KVM <kvm@vger.kernel.org>, linux-s390
 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily
 Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 0/2] KVM: s390: fix longstanding s390 debug feature bug
Message-ID: <20261204151616.609e3fb7@p-imbrenda>
In-Reply-To: <83b2ae51-f59b-42a4-9bd7-c5f6aefb90ff@linux.ibm.com>
References: <20261204091131.150681-1-borntraeger@linux.ibm.com>
	<20261204134927.06e4013f@p-imbrenda>
	<6a2f1a6b-2b4b-401d-8f1e-83ca6341da81@linux.ibm.com>
	<axK8odywEmjnAzk6@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
	<83b2ae51-f59b-42a4-9bd7-c5f6aefb90ff@linux.ibm.com>
Organization: IBM
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfX31JeTtLzG9BN
 IXUI1UyEp3sfx9DW7XCnL3IfixMdFaHSnUhHwJGulzjR5Bg2EmBhexe7uosaHjzdSZEe1ASQTRZ
 Jk9Rhm1AvAw6ILAH0nfEaHXWguguwYLoAoMWyn05I/F/dFrGyYg2XIsZbqryeTOLXPOZIqVX6nl
 PQXviPos37YBDclDoFLoMFMjS2Ht2a8tIJ+IBm3cn9S27xAlC02Uh6UmRb6Oq/YEy6TVq8dyWL4
 M6Bp6A5vp3SOdAv5okKIohHYsgOv67N8OIg7VgATcH+AAAlCxBHsSd7K/nYKB1I812CGZd62S+l
 1Jsm6is2B2YPKLXjfhcgrCbONDEuDS74QfuOQHKRM119k1oPlk/k9H+2FPO/Dz1TdmBrO3V509k
 wDGHbCL7vTxBAUagzcqGScXaGSy1bz8fE50lEd/OdhvNedbVUNGPd2XNJ3g/k+3d/xqRw+NNzWI
 PR7TQdx9FN9O0g1sW6w==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12cb37 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=h6yyfECXyu_KQ17qSXYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: 7Ig2csEl745Hiw47Gr6TOPh8M1V9B0Bl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfXz5wCddXY5m+Y
 MgfgY8Am7UjMRzdK20gsEb+63vjgPaYFklz2gHQC59UhA/JpBDyJwT1Uuo2By5yedZcjgtAxSpl
 aztBxaPzQCTLRpByeop1Tkz/W+IWqKY=
X-Proofpoint-ORIG-GUID: 7Ig2csEl745Hiw47Gr6TOPh8M1V9B0Bl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040056

On Fri, 4 Dec 2026 14:50:51 +0100
Janosch Frank <frankja@linux.ibm.com> wrote:

> On 12/4/26 2:22 PM, Andreas Grapentin wrote:
> > On Dec 04 26, Christian Borntraeger wrote:  
> >>
> >>
> >> Am 04.12.26 um 13:49 schrieb Claudio Imbrenda:  
> >>> On Fri,  4 Dec 2026 10:11:29 +0100
> >>> Christian Borntraeger <borntraeger@linux.ibm.com> wrote:
> >>>  
> >>>> There is a longstanding bug in s390 kvm that was already fixed by
> >>>> the arm on s390 variant.
> >>>>
> >>>> If a process creates 2 VMs the s390 debug feature does not work:
> >>>> 	debugfs: 'kvm-<pid>' already exists in 's390dbf'
> >>>> Fix this for s390 and change the arm64 variant to match the numbering.
> >>>>
> >>>> Christian Borntraeger (2):
> >>>>     KVM: s390: Use a unique s390dbf name per VM
> >>>>     KVM: s390: arm64: Use a sequence number in the s390dbf name
> >>>>
> >>>>    arch/s390/kvm/arm64/arm.c | 3 ++-
> >>>>    arch/s390/kvm/s390/s390.c | 6 ++++--
> >>>>    2 files changed, 6 insertions(+), 3 deletions(-)
> >>>>  
> >>>
> >>> I don't like that the counters are global, and not per-pid. Apart from
> >>> the fact that it doesn't look nice, it also means that it can overflow
> >>> "easily" (think of a system that spawns lots of very short lived
> >>> micro-vms all the time).
> >>>
> >>> can you make it an atomic64_t? (and then also increase the size of the
> >>> buffer). That way still won't look nice, but at least we can
> >>> exclude overflows.
> >>>
> >>> otherwise make the counter per-pid, but that sounds unnecessarily
> >>> complicated.  
> >>
> >> agreed. Lets improve that.
> >> I also dont think the s390/arm variant (getrandom) is ideal.
> >> The fd number would be ideal but not available. Let me have a look.  
> > 
> > Two ideas that come to mind:
> > 
> > Assuming the case that a process spawns multiple VMs that attempt to
> > create colliding debugfs endpoints is a rare exception, then you could
> > add a slow path that queries existing entries in the debugfs and
> > increments until it finds a "free" spot.
> > 
> > Alternatively, you could encode (a hash of) the address of struct kvm
> > into the node name. The tuple of pid and struct kvm address should avoid
> > virtually all of the possible collisions.
> >   
> If they try to do that then they deserve the error return code that we 
> send them back when the names collide... This is not about safety.
> 
> We need to make sure that a legitimate user won't receive the error.
> Not sure why anyone would need 64 bits worth of VMs in a single pid though.

the problem is that the counters are not per-pid, they are global

if they were per-pid I would agree with you
