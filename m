Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390580;
	b=zbV98fMXRSqC1DyH9PigiBdaFEEFqnuYpaSrtaoW3Qu3e4KIQf/ztb6rt1pDZcXim+g4
	 p27yanxCo5ECD4oeABcZPJ/enXU3FUQadd0nrBOIUUxqLWxxRmHrM69/YYdwrMJXvkNvX
	 ooFgVgDEfxXWxpwU2ZMsvwd3saOtP0aokImqdiMVLqhz5hvDf+IRqj+Sk7GwDKZeeRvYL
	 e/3iNvfz7S91KRdBIkI7ZoOwkcWn9KJ50pUmQ5yW7SuaGphP99DdSOMYaJRhxMfji3FXX
	 zE5HcMus1izo1/WXDBsgh2X6k70baOkkm4bgDJWOZDfDPQdQZD0NQ++a8u650/vYweA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2o/4ofv1BWDPxmIHcGOXUy2czyXHt5TFI9rkASho+J8=;
	b=aVOPMdWOnFcaxJ4g5GX8tuQeHZQqJbXYsHa2d4LnqrKpW+DCFzSH/cD+UP7z92mGlqN8
	 OedzJ5vPil/kS3Z01iB58ViQlqLD1hhzoS4KjxpJh4DH8n656i/hvIV6sy9NpL48gbupi
	 WhwFLMh+dYnfC+8SYQb9aXaQPsy3jkY1G+sUs8Tmwj/HyXcMplmNeh8cTgYXBiGy0UA0d
	 SDxiWEVqtVB7BvWWjGLE3T7ZLcHJCvZ1tuHse5+64jhkD5WIqhf4nacp7X0pPqhiEqKI2
	 xHxOSB74TZFvL9crE7YVHYDtHhP9LhBcVyG5L2VH/t4jwNef66mNSDluul1f9EEItAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JtyNKLgo;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41299606A687;
	Fri,  4 Dec 2026 13:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41299606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JtyNKLgo
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYc0r366818;
	Fri, 4 Dec 2026 13:22:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=2o/4ofv1BWDPxmIHcGOXUy2czyXHt5
	TFI9rkASho+J8=; b=JtyNKLgop8/wU2PFV/UFYfDvnzIbVjqyw3je/4Jij2EH+g
	/+2gWHlRGRchjXjHwfepBD+DYJ+OiAjbVXwjGaL7Ks8PlXqwk/mA7kyT/FgeI/cq
	7hFwz2DC2Hp4EEQQKI7HrfwO/uT9BWKv31o9q4O8/YBQyd96YjefS3InIrbyQiPP
	cJoLtOKINAp6d6ncV4smduk3ANkrSrb6PTsvzgIfEPmwpyq3Q002Eqh47H+koPxF
	rDNHITJDiXH8la+Lm00swOrJ3snOx4e4YJC6WYbc1m3o6ttmr+6TZFAhQDPcktGd
	7/y5z8+LRf8/wN+39SB4s5e4edEvS/vkDTMatynw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgcsu0e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 13:22:48 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJLqN1936711;
	Fri, 4 Dec 2026 13:22:48 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1njqq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 13:22:48 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4DMib839584188
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 13:22:44 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 48B1B20043;
	Fri,  4 Dec 2026 13:22:44 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 29F4220040;
	Fri,  4 Dec 2026 13:22:44 +0000 (GMT)
Received: from localhost (unknown [9.111.19.133])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 13:22:44 +0000 (GMT)
Date: Fri, 4 Dec 2026 14:22:43 +0100
From: Andreas Grapentin <gra@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 0/2] KVM: s390: fix longstanding s390 debug feature bug
Message-ID: <axK8odywEmjnAzk6@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
References: <20261204091131.150681-1-borntraeger@linux.ibm.com>
 <20261204134927.06e4013f@p-imbrenda>
 <6a2f1a6b-2b4b-401d-8f1e-83ca6341da81@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6a2f1a6b-2b4b-401d-8f1e-83ca6341da81@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: a66sH2PjkUv6-Hd8Gt_usyXfb-6bIm9B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX+G68huqUKx5I
 /5HNBrnAviFjQXLfRck5GCGZb9s+/jnAPnv+BbZrUQV/efoyx36kkxG6LgSiSm8ICSydU4YGqCH
 PnCHC9kglfN7p/i3c44fCs9vy8Ax602GtRxwPbDs5fiBf4YWAaXDs3eGQqT8Ymdcfvz3EDhVjzt
 YEBJt73L8ZTRGs1Wn+CAaQvkC1KSFTFuQ7Xdxtaaubg3gZ7SP9XQoAvOoUaLZ9v//knJhNQidgj
 Lt3H7hS0S7lIV8J8Gqd6yOxzOcU3sYedl/2N21KTgwrgcujklwimviJgpLQDSU8ysedpz0HOnx8
 vex+Imz7dLPBvSAlzM2aXLC3PjF8S5iGgC8ndSFrEYuNa6LPB+1R7nVgrsR++oGRnU/2VTnhci4
 qjXZkqf1MQ16gmKnpDUMRiVaC04C5Bz0Oqc5RS0TA+iPflZgHgbo/MqdNAXn0gdKSIsehjMWEdb
 en9PBxd9QzlyCL4JOrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX+/s2HBgMSoYv
 W9xRuwXffQMeAK41lMpiCnXnn2RESJuxrX3NqptK5QXTc567wPiOQkzYpb/q2F47DBUxgMNC7Uf
 5F7E/P/V6UP4gPpHOEeInxEs6/sC/is=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b12bea9 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=tNlI_3MpKtvfOUKEayIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: a66sH2PjkUv6-Hd8Gt_usyXfb-6bIm9B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040052

On Dec 04 26, Christian Borntraeger wrote:
> 
> 
> Am 04.12.26 um 13:49 schrieb Claudio Imbrenda:
> > On Fri,  4 Dec 2026 10:11:29 +0100
> > Christian Borntraeger <borntraeger@linux.ibm.com> wrote:
> > 
> > > There is a longstanding bug in s390 kvm that was already fixed by
> > > the arm on s390 variant.
> > > 
> > > If a process creates 2 VMs the s390 debug feature does not work:
> > > 	debugfs: 'kvm-<pid>' already exists in 's390dbf'
> > > Fix this for s390 and change the arm64 variant to match the numbering.
> > > 
> > > Christian Borntraeger (2):
> > >    KVM: s390: Use a unique s390dbf name per VM
> > >    KVM: s390: arm64: Use a sequence number in the s390dbf name
> > > 
> > >   arch/s390/kvm/arm64/arm.c | 3 ++-
> > >   arch/s390/kvm/s390/s390.c | 6 ++++--
> > >   2 files changed, 6 insertions(+), 3 deletions(-)
> > > 
> > 
> > I don't like that the counters are global, and not per-pid. Apart from
> > the fact that it doesn't look nice, it also means that it can overflow
> > "easily" (think of a system that spawns lots of very short lived
> > micro-vms all the time).
> > 
> > can you make it an atomic64_t? (and then also increase the size of the
> > buffer). That way still won't look nice, but at least we can
> > exclude overflows.
> > 
> > otherwise make the counter per-pid, but that sounds unnecessarily
> > complicated.
> 
> agreed. Lets improve that.
> I also dont think the s390/arm variant (getrandom) is ideal.
> The fd number would be ideal but not available. Let me have a look.

Two ideas that come to mind:

Assuming the case that a process spawns multiple VMs that attempt to
create colliding debugfs endpoints is a rare exception, then you could
add a slow path that queries existing entries in the debugfs and
increments until it finds a "free" spot.

Alternatively, you could encode (a hash of) the address of struct kvm
into the node name. The tuple of pid and struct kvm address should avoid
virtually all of the possible collisions.

Thanks,
-A
