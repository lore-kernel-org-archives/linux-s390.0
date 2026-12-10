Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891722;
	b=yexRdez7JXYGuhgvKsCU1J/Z6gt5gnrFNMR2UfQz56xJTqelutb83TzUj7NmLJ+gtSvy
	 U25nau82+pf+70ajrwcKFoZ+b73c0B6LqFXgaUYxv03UBq/yclACQVmfvdq/d1/K4YyNb
	 dusQjl+bTDuWp75x0Ck1lDeZqLMbJCfAcQ4+VkqSZGfLwOgtCVngKZCoJ0Um5SZI5OJ0M
	 3C9TBhKd8L38qdzRMGRCJ6FlAyUgckYu6IPmUSpJGtEcxlkaiQIDow8Kdi1pSBtPkHub3
	 BQ8t/H+ooROAdqZvRaClGRMA1FxdKjXguRoyzttLc1X+AANyqy9eSSzz5/1GXrB/5GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Hg1PopiEPpcoRnqN+KOOsEuxXffxed/emU9wgg+W8II=;
	b=XMaHF5BVgiEiwK8W+YJIaQWqVczACxU4Zucq6Ok1g/MiKgd2JbB6OGXzxK6N/9zjS4wl
	 Yir0pcNgM0uPhUaP+snHBkDyTPowvlNG0oai9yAUbsoHW4KtmngdqEN2gNgRJch3MVJNL
	 oPMRBsuIWqcC3gPi6Pgn0KdJ/ISTDHkMHO/TRF/OYwISrc4nsEtvyTPdDYGwuJI7DfGAx
	 EUENjQvFgyzZl1cq1X445Kv3nCPAa8xrMrcghqe3wpILsVPeCVBQGiRospME/ZCpxiXaX
	 Hi6/86lLz+Z2vAAW6o182Pjvdc3r9F60bQQx0pUfGttW6mOeWRsDnuYgopSB6bxo+Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fnJvgvkC;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214E4606A31A;
	Thu, 10 Dec 2026 08:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fnJvgvkC
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NMCnT1847725;
	Thu, 10 Dec 2026 08:35:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=Hg1PopiEPpcoRnqN+KOOsEuxXffxed
	/emU9wgg+W8II=; b=fnJvgvkC8ikqCUGoxvIk5hrMiVWY0Q6JhyOijW5EVEKORt
	hu8k9JEaveLsjhIsC86XWs4hJ+o/lNpbatuoIwbYVQH9POahdsvNWZ1Dg96agS8y
	oQNAg22zvK8cd86gnjVY0A35qEG8BFI/FDl+pxh1wmV22JVDm+C0qplr693xRsAT
	8+t0EorwjOSnd7qdh4kWUS1wk7QMHTnbC/bCssJ7+DYMblVDIh1G1RaBZDTa4rBo
	TTn9T0FgJHnNZSsWiGFamUgBPLFFKdU/olouifGKuJwh6SeyUwMrTyxCcjMwDw2C
	vyTh5T899ZTprZlk48oSjJVPENE89VFJFPwCePqA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r08y1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:35:19 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7A9vp1052832;
	Thu, 10 Dec 2026 08:35:19 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6d0wh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:35:19 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA8ZHtt24379990
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 08:35:17 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B8EF858066;
	Thu, 10 Dec 2026 08:35:17 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 48BD558052;
	Thu, 10 Dec 2026 08:35:15 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.134.87])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 08:35:15 +0000 (GMT)
Date: Thu, 10 Dec 2026 09:35:12 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        KVM <kvm@vger.kernel.org>, linux-s390 <linux-s390@vger.kernel.org>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>
Subject: Re: [PATCH v2 1/1] s390/perf: Do not dereference cpum_sf sample
 register
Message-ID: <161fdfaf-ef67-4179-a4ac-8567cd44d99c-agordeev@linux.ibm.com>
References: <20261209134053.231684-1-borntraeger@linux.ibm.com>
 <002c5063-4882-4c79-b201-fa7c456f14b6@linux.ibm.com>
 <26e18341-ef8f-41b2-b9f7-b15446725880-agordeev@linux.ibm.com>
 <a7a76962-58c5-46c3-a1b4-526a25ef4d13@linux.ibm.com>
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
In-Reply-To: <a7a76962-58c5-46c3-a1b4-526a25ef4d13@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: jYLlJTxqSZ1UKy7ArVxXmiOXj1WJZZET
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX/NEcVwcUSznX
 PMyyGJinZmHssI+RVbKTZv/pAgonFZfWsz8q39yfYwDJSg/GcuR9LunxVEej4IAnSe/8IKixdYu
 OR0Tle1qC+pVocu4aiTvO0ySR6xxJHZUvnoMlgkNkKnKY01JW6DwbT5Yc21ETeQ+fV9yztx75y7
 4oyrsf3czcjSA4bdCqKm+kRdDwpi4s5/FesfaV2dz0apoffVve18yojR9G5ByPFl2IMCSVzl6WI
 XLB2Y3fdCp3gunvggvj0se94m3Pgh+Sn1832ZMb2V+o2Wt8Ax7uiaNs1qfE/rY2V631Nj2Yp+nZ
 cLYnqexAHZsenbsqbAWep3frbCPxrHNC5cdE11COEE5Ku8ys6nO6/tCtotvoCAENVMmZkJHQvp3
 n78tjA4mAaElrL5EFuY+EzoZr5UfvefXIIRu0b6CJdRcLeMkCvYdHYuumKFSl4+gAKaJXrByCwu
 Z81cgXYFM01VWPsZNpA==
X-Proofpoint-ORIG-GUID: jYLlJTxqSZ1UKy7ArVxXmiOXj1WJZZET
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX7Hh1wpTZba+e
 8ud4eJm7kRkjcZa4smsSjHcBtLvXZcJNZhf22J8LyQRt0E562yyMFATaLxtUpM6w6gp5/3IXCG0
 aizaEb/1kN9xU9ccEEXpoGZn/V9VziA=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1a6448 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=_S4Lp6WPtOcLkUZuOGwA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033

On Wed, Dec 09, 2026 at 09:15:53PM +0100, Christian Borntraeger wrote:
> 
> Am 09.12.26 um 21:06 schrieb Alexander Gordeev:
> > On Wed, Dec 09, 2026 at 02:42:02PM +0100, Christian Borntraeger wrote:
> > > I forgot the cover letter
> > > 
> > > 
> > > Fix cpumf_sf corner case
> > > 
> > > This was detected when doing the arm on s390 support. There is a corner
> > > case with hardware sampling and virtualization exit. This can result in
> > > a wrong sample (normal kernel config) or a kernel crash (debug kernel
> > > with prefix mapped at an address != 0).
> > > 
> > > Heiko, Alexander, Vasily,
> > > 
> > > There is a small conflict with
> > > https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git/commit/?h=next&id=467dd748916e3ea16dd7a465c6330004cf27e55d
> > > s390/perf: Recognize SAE guests
> > > 
> > > so we either run this via the kvms390 tree, wait after the merge window
> > > or communicate the fixup.
> > 
> > Is this the conflict resolution you see?
> > 
> > --- arch/s390/kernel/perf_event-conflict.c	2026-12-09 21:02:00.035910414 +0100
> > +++ arch/s390/kernel/perf_event.c	2026-12-09 21:02:27.945383070 +0100
> > @@ -63,11 +63,8 @@
> >   static enum guest_type is_in_guest(struct pt_regs *regs)
> >   {
> > -<<<<<<< HEAD
> > -=======
> >   	if (user_mode(regs) || is_cpum_sf_sample(regs))
> >   		return false;
> > ->>>>>>> kvm
> >   #if IS_ENABLED(CONFIG_KVM)
> >   	if (user_mode(regs)) <-----
> No, its basically moving the 2nd condition to this line.

Ah, of course ;)

I would prefer not to spray the perf_event.c changes and
route it via the kvms390 tree then.

> >   		return GUEST_TYPE_NONE;

Thanks!
