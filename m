Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001136;
	b=gglXLVrrFz9Agc0w/bb5ifgplX0Eqb7o2Xf1phbAm23e1AIkitWaymIbkVIGQAu6d46c
	 uN5uY03/I3UpE1WN+1OkJoJ9IiPtmWduh5Zywke3xXObRbpYCnJ8Vu9cfHA8ECoU+pfS2
	 ybVux9JUEXBAzTvboFbSn1+t7dAnA3hzlgUanJx9RLLjKl9uGESQ1TINgs5qve/V+VTO8
	 pf50O/TXTYMTNSrNgwapRDaztvVyElRoabOL4ampw6x7ada5Zk3Fc7ZN2UGiatedRR5cX
	 /Kp06Bs3KVX4ADrIMiajKSYdP1697j/P3RG9Asu7JoisYK56cnYD86BKF2lnTat2rjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TKCbar0StDm21OQCBUbU3mKHrC7hN12/nk+EL48iiMw=;
	b=SIKS6yY7WupQ19700x7rtq2/802IK2noPcejMKECRtsjxrXc75KfNYAoWW0q3bgvjjRt
	 ny6zBB+NgT0mYJ/dbiqaQsoaUslKzAMzeOFdmfSuuSpXqo1lznFsyhh2tHL8un/g8ZI1V
	 pvcJAwY7BBAlzj2FhaHy7CtZLogSbbVvF7XDPfEp7MJ9qJqyMG4C0HRz7ViSgRy+sBRLv
	 pXfO0UrFf/rnALUpTX3pLTnMuKlH38MlDrbh1m4zbso3yN1Aw0GGsuwhMMueDoSEGTWZl
	 RmD4amDxZ/DnGiYF04/14nW47pHJIurJZSFW8hE+L3iaQDoUETp4RDXJzn189Gn8JOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Lq7dpxKu;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49B8606A330;
	Fri, 11 Dec 2026 14:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49B8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Lq7dpxKu
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90E2h3453351;
	Fri, 11 Dec 2026 14:58:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=TKCbar0StDm21OQCBUbU3mKHrC7hN1
	2/nk+EL48iiMw=; b=Lq7dpxKurLVde53dWhIaOyKfuciidBa51WxcZGvfYkkLC9
	J7+XIHd4TXcS3fusL1qlttz0nC71IHyeBIz/sRvIYL9uExy/GBgtjLyEePPjF4K1
	oeF0MtrofPwck8B2wDyI0OxviykGRGJYFIQQ3RhIhIlZnNopuVGtEsE9nh671TWb
	nx2djOEh/yTlo3w6gG2izNY7gaCIdoTFu+HTy1wIDchSKwqtdTLLWcafey2GmjPe
	BsZr2/fPAYq0zZBBbT26EdjZVFMM1W46eYjH5qlJbbdWIkHjb+qa7M+VK0eOP2aR
	oBSr+eCm3R36QADUH2pl7ofFg1Bt3+90+AK2NwRg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r7mx5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:58:53 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDmYlf1361340;
	Fri, 11 Dec 2026 14:58:52 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuy9m9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:58:52 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEwpFK58523936
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:58:51 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2478A58061;
	Fri, 11 Dec 2026 14:58:51 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A1055805A;
	Fri, 11 Dec 2026 14:58:49 +0000 (GMT)
Received: from osiris (unknown [9.87.134.173])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri, 11 Dec 2026 14:58:49 +0000 (GMT)
Date: Fri, 11 Dec 2026 15:58:47 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v3 07/19] s390/vmem: Use generic page table allocators
 for vmem page tables
Message-ID: <20261211145847.9023B0e-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-8-hca@linux.ibm.com>
 <179692144863.4191794.15200932864109670458.b4-review@b4>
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
In-Reply-To: <179692144863.4191794.15200932864109670458.b4-review@b4>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: TdRLarLoBStk6Tw_5O-obVNhq_1mcf6s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX1m+NxcRqaBlL
 wEG7TJxBx65TUxBCg7zXzpp9/fIxKJsclJm0y1KH5YQnNasMDYSlN+9elsTSBYq1yFpcM0tVJUf
 HS95Ae1Kz/ikEkSvkqaQ38kN9F7vBBrZa9Alb5olN/YeL2mV/XAPaH/GJA1df8UszlFg3S6vP8o
 iQ2+qjQriBY9iEyxK97FZxiTHIfs3yQFFJ1t8ff9DNqFaVd1Bkqa+sDBQNDkoPnGF4Bl80yqmX2
 p4q1shjJ6KKEPDvhs0x3l6Elb1iNdJbC5pigEqT7onBAhSXIaHfk+5PL1tHppUhBbp0AooQb1O3
 oplhEk1dbOQAYOkNnt+Ql7J8LeTAEFCDyGdR/m0K+XxOG2lDaMA3qxV2tBFDSJ1BnNvLoLVTIjR
 ecIAleKc9sIXCeA45+P7f6GspdWxv9+cCHgkX/xiSdV3LONdeQHFuGyMClDbRbfryKO45jyl2Ku
 1HEvbAkWOs0Bk4pe/Eg==
X-Proofpoint-ORIG-GUID: TdRLarLoBStk6Tw_5O-obVNhq_1mcf6s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX7lCXT6DrA0PN
 QIKUcRIyXNakYotNeclhMKeF0hXjzd913slMQ1ogZybNToWdkD5jMOI+LpU7bTV8OinVWOEbvIb
 MHYivhM6YNqibRRd6/gEhjmQLGb+KiQ=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1c0fad cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=Z4Rwk6OoAAAA:8
 a=R3YlljEi9pjt3121J_kA:9 a=CjuIK1q_8ugA:10 a=HkZW87K1Qel5hWWM3VKY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

Hi Mike,

> > +static void __ref vmem_crst_free(unsigned long *table)
> > +{
> > +	if (slab_is_available())
> > +		crst_table_free(&init_mm, table);
> > +	else
> > +		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
> > +}
> 
> My bot found this:
> 
>   The slab path here is missing pagetable_dtor(). Every table freed through it
>   leaks CRST_ALLOC_ORDER pages of NR_PAGETABLE accounting. This happens when
>   try_free_pmd/pud/p4d_table() run during memory hot-remove or DCSS unload, and
>   after patch 15 also on every collapse_pud_page().
>   
>   crst_table_free() can also receive a reserved boot-time table that was never
>   constructed, so the destructor must run only on the non-reserved path. For
>   example:
>   
>   	if (!slab_is_available()) {
>   		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
>   		return;
>   	}
>   	ptdesc = virt_to_ptdesc(table);
>   	if (pagetable_is_reserved(ptdesc))
>   		free_reserved_pages(ptdesc_page(ptdesc), CRST_ALLOC_ORDER);
>   	else
>   		pagetable_dtor_free(ptdesc);
> 
> and I think it's right.

Any chance you applied this series on a tree without:

commit fb1f52bca3cc18ab9b78c3d2144e59eb964c1ae1
Author:     Muchun Song <muchun.song@linux.dev>
AuthorDate: Fri Oct 30 16:37:59 2026 +0800
Commit:     Andrew Morton <akpm@linux-foundation.org>
CommitDate: Tue Dec 1 20:10:48 2026 -0800

    mm: remove pagetable_dtor_free()

With that patch your bot should be wrong. I was looking for
pagetable_dtor_free(), and couldn't find it, that's why I ask :)

This series is based on linux-next 20261204.
