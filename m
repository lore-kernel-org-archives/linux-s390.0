Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181931;
	b=5L8ZV8MUnYQm/PUHCshpqX1noLtd1cvgrPL/whkm9yW7IlNm+B9qdPKI+J1Bpdk4la+I
	 MCbkDUgm1XYO7HaK4YR8CSrkHZuqJLI0zRcyFgpFhOgdodgRr2m0MtwRVskN0ma9jILTa
	 0uuduKjOBmpV9DE76fgp1bVjhKe+Wj+VoCkySAFSCymCnyTLMYB4xuAsNN3mZWVxO30Ug
	 nrbGvDjNCQal5wwZpEjVoops5ayVhmQj4sa0Rb+0Jkt6nPUeRbVTV6Kc8WakKFyybC4rA
	 y4J+eaf6+1KjWD8eUcydyfCneQJYgXhmKMtitJldadOSWMU640Sm5FjJbzfW9gupvkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181931;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AC+vz6lZHovEFadobr2s/WKIOmS6QCyD1y5WJmB/DDQ=;
	b=YBOluqS80G4aVajcQ/S7aJ9pUZmpbO0I2Gs9nYZdjYxhxNgWIS4YfDSe/ndBURq4yo2c
	 6mVg+0VfpyDZyYeI6GLMrPMnRUZvXu+nUlbM9ZEkTl6fKTMg6bxcxnvv5LRWgiG6gM0xd
	 AoTQYz5oIX6XbOw45dIM7Iv6/2yIHPEU+Y8X9/iNSh8gjUnyiFArAmuW4aTRN488xL421
	 IPqxESzBq70J73n820bzR2lMCF1XtKheZdMxWZYvAHwyY90ukiRU8Pfm6nInzcT00V3as
	 rlG4WD0WqF1y/a3vBk4g2XHin4a3Dnb4A1nd5vUD1NoAJOzH0YPfNFwOV2MxgAeWiHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bxb+rPdm;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F61A606A31D;
	Sun, 13 Dec 2026 17:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F61A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bxb+rPdm
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCJ0IqX775679;
	Sun, 13 Dec 2026 17:12:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=AC+vz6lZHovEFadobr2s/WKIOmS6QC
	yD1y5WJmB/DDQ=; b=bxb+rPdm2Eo+zCUmDUjFwmL3Ru7Kgtdi/B7Rrar5p6RwPH
	mExBH4rDdhyZvzHXv7QG060VZnxUpEPOF8p2QzKHmMGxECVaZd0+nQJUl0QSUhg9
	sni2mH/fGIMYHQTJ733/bBj1N/1FRYv1ByhvTDG7ZYiZn1SHCqt7cBa4zOQyzGW9
	vqUdXguqTE+A86ekXJTZIsHFXzvl/juNPEtZ4B6ZX+NkRL2pGWcojqbxOTNPprIh
	PXAN9z+6K4GkLMxx5i1TnzjH6oy3Us2YTdEaY7/mbSEMD16tTswwYCXXiiSqj1Zk
	ekDP9DVoQZNnq+drZYbRFb5atX2n9LFq1ke9pWEQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb5ask-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 17:12:08 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDH57xo3004658;
	Sun, 13 Dec 2026 17:12:07 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9y9sgs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 17:12:07 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BDHBCEC11928072
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 17:11:12 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EB0FA5805C;
	Sun, 13 Dec 2026 17:12:05 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DEABF5805A;
	Sun, 13 Dec 2026 17:12:03 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.38.177])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Sun, 13 Dec 2026 17:12:03 +0000 (GMT)
Date: Sun, 13 Dec 2026 18:11:58 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v3 07/19] s390/vmem: Use generic page table allocators
 for vmem page tables
Message-ID: <d3c88135-c3ac-4ff4-83a0-3a4ccc64e946-agordeev@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-8-hca@linux.ibm.com>
 <179692144863.4191794.15200932864109670458.b4-review@b4>
 <20261211145847.9023B0e-hca@linux.ibm.com>
 <ax5-7Xrok9Iq7WnD@kernel.org>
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
In-Reply-To: <ax5-7Xrok9Iq7WnD@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Lg669hMcGIvDuuyaZUjrWjR8BqfMcdmo
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b1ed1e8 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=Z4Rwk6OoAAAA:8
 a=bcExPv5UnZnLDKWD55AA:9 a=CjuIK1q_8ugA:10 a=HkZW87K1Qel5hWWM3VKY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA2NiBTYWx0ZWRfX1U+9LPlQKrUG
 Y5GMoIorq3h3UdQ01UT62YVWEisqqL1b9M2YK/jGS2Z9p9kfxRTaLbEITti+YU+R7IaUJszmrr4
 4Pgl4e+x/gqk1Z0Xp1ZWEZwcf57vHtmJQwUlq54Q7/ohqt5qrhgQjZNxwo9NKRn7FpsKCq/i9SD
 wK6NkFTTiOgw3zv//UoYi9xq/0OApAvBhsOxzbl7jdJ5jTlQdV/caZXmFdtcK74gpR4T6206DB3
 PNS8v/hrM9uPaxG2vkL0yfTm4ys0bfOA8pelHjFPXxNo62vJ7+fljs5Rkrdmc6M9p4aNtX9gtCt
 yckz0/pG1QoxdD/+5isyLXT661+FYSV3kDZZxOjxWi8rhtOxMoulEgg9t4jX/+d7DbnlZsKhU83
 IMEPObXHt/20aNp2D2z8n+M8tMndzF81fguLP3bGCCcs6eTYDPwwklkSc6aSXmHMyND2Tlntf/W
 swy5RHrqh44jJrBmsww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA2NiBTYWx0ZWRfX+Z4L3PuEs713
 KNObEH+tVvX4Say7nXiGJEpCBnVwomsmjLRZYmHoCCvHHRz/eZJoXgL+2xnmIlsHLGRz4ehtpgT
 vKVlGCKgomHQDT7aIShvKHztsxRnmoQ=
X-Proofpoint-GUID: Lg669hMcGIvDuuyaZUjrWjR8BqfMcdmo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130066

On Sun, Dec 13, 2026 at 01:18:05PM +0200, Mike Rapoport wrote:
> On Fri, Dec 11, 2026 at 03:58:47PM +0100, Heiko Carstens wrote:
> > Hi Mike,
> > 
> > > > +static void __ref vmem_crst_free(unsigned long *table)
> > > > +{
> > > > +	if (slab_is_available())
> > > > +		crst_table_free(&init_mm, table);
> > > > +	else
> > > > +		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
> > > > +}
> > > 
> > > My bot found this:
> > > 
> > >   The slab path here is missing pagetable_dtor(). Every table freed through it
> > >   leaks CRST_ALLOC_ORDER pages of NR_PAGETABLE accounting. This happens when
> > >   try_free_pmd/pud/p4d_table() run during memory hot-remove or DCSS unload, and
> > >   after patch 15 also on every collapse_pud_page().
> > >   
> > >   crst_table_free() can also receive a reserved boot-time table that was never
> > >   constructed, so the destructor must run only on the non-reserved path. For
> > >   example:
> > >   
> > >   	if (!slab_is_available()) {
> > >   		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
> > >   		return;
> > >   	}
> > >   	ptdesc = virt_to_ptdesc(table);
> > >   	if (pagetable_is_reserved(ptdesc))
> > >   		free_reserved_pages(ptdesc_page(ptdesc), CRST_ALLOC_ORDER);
> > >   	else
> > >   		pagetable_dtor_free(ptdesc);
> > > 
> > > and I think it's right.
> > 
> > Any chance you applied this series on a tree without:
> > 
> > commit fb1f52bca3cc18ab9b78c3d2144e59eb964c1ae1
> > Author:     Muchun Song <muchun.song@linux.dev>
> > AuthorDate: Fri Oct 30 16:37:59 2026 +0800
> > Commit:     Andrew Morton <akpm@linux-foundation.org>
> > CommitDate: Tue Dec 1 20:10:48 2026 -0800
> > 
> >     mm: remove pagetable_dtor_free()
> > 
> > With that patch your bot should be wrong. I was looking for
> > pagetable_dtor_free(), and couldn't find it, that's why I ask :)
> >
> > This series is based on linux-next 20261204.
> 
> For me b4 applied it on an earlier tree that didn't have Muchun's commit.

FWIW, the Muchun's commit hash changed from fb1f52bca3cc to 41102f527778.
Any chance you re-run your bot with the series on top of 41102f527778,
or better on top of the whole Muchun series?

commit 41ee3769aa8ce03a17025371fae62f4c5bccc1de
Author: Muchun Song <muchun.song@linux.dev>
Date:   2026-10-30 16:38:00 +0800

    mm: remove redundant pagetable_dtor() calls

    pagetable_free() now runs pagetable_dtor() for constructed page tables.
    Calling the destructor immediately before freeing the page table therefore
    duplicates the lifecycle handling at each caller.

    Remove the redundant calls and let pagetable_free() handle the destructor.
    No functional change is intended.

> -- 
> Sincerely yours,
> Mike.

Thanks!
