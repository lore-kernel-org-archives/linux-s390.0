Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264308;
	b=ZYbpOtdVeRvn9rM8DM4UGHY1XeemzdUFuTHA6Tnxlqm7+WcwBo1BqxYtViFd82ySqQcs
	 2907wnBghizSLh/AdLezJ4BUYg9/NRltFrYkrQb30sbhSzMPIjQQPAtMbjJB2rMfiQTAv
	 j+vBmaKeUFKkKQjgI8YZRQpiAVlcegNvWOSJatxtHx8a3ovZVergl+/rnAFwUpZdE4xqj
	 m0q0ssMRqrD/P5+MOP6L9zToybLIULJRrAluTnS9aAJeaMR3GkTIw8HLq8nmw5YhuyZxG
	 t0OJK2nFsZFUSnvKtaPuRySFGNFGQJTwKbyHHVu50HkZoPw2COXp9SJB+3oRFsCNofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=unZ0AqTjE6bWiH5PCwyqKV8nGyLfBso+gnEmz5Uck4w=;
	b=48ZgT08derIxf5nb/B++rtFeEv3tikYGXGeRND576MIiqAK5FJfHwpbN6OqZ5XhMrICp
	 zG4ddQvZXJeycZEiznDTPXBoPk858FKVw2OCcTZ2QP/w8eVAtdnRmmYM6YM+MZSOwPFz/
	 Lk2YrIA5b1YmvPtx49WxKSmTRK0FfklVByzdp0Y4z9pNl5pmBttaLTsQ1NqNZj1mJCD2K
	 3jhm0prPxRGBxJogi43lxBWxqvpN6N2DklG8rhjhv7Uztxd0oc16ZVNjUUsqYZopYK6yi
	 dB9UOJ/RZgC1TCoV92abzH8DUcdor4OSvfKKZ8G1np+L3yviD2TjJf3P4gI9kGjsjYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l096m+mD;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D1F606A32C;
	Mon, 14 Dec 2026 16:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D1F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l096m+mD
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEE0EI51782146;
	Mon, 14 Dec 2026 16:04:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=unZ0AqTjE6bWiH5PCwyqKV8nGyLfBs
	o+gnEmz5Uck4w=; b=l096m+mDSKVmj6tA+amHRGfJQ6zn161ALT8dxyQLK7QsqS
	JwR2Gh4u2qf+BYmuqjlJ6t+EG2RShJMGpixkcs8cKZAFYNUiujLr1D/r8Vkbm16Z
	DfouQpYxbqxqOcwxnkpqOZST3vPEh6CQmaszT/nkWTpKfTO0ljN7IroX3OKN3phy
	l3f4htftFs53U19K4J7LLHPb0xtAV7pr5MKqWGoQgLEqM5CiuFDD526ovz1gkaIN
	P9cMQwgLcjr+RcO3P5zzi+z/J7+0EIGKBM4PFgzO5DGQ4tz42+Q3zoXlUoqzN/i5
	iW9qcsh5qJXb+Yfcw0fYkt3n0krd/aWiuxMP3i/w==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb9pw1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 16:04:48 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDnJsY976187;
	Mon, 14 Dec 2026 16:04:48 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ydat5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 16:04:48 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEG4kdH4194978
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 16:04:47 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6002C58056;
	Mon, 14 Dec 2026 16:04:46 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1AE2058063;
	Mon, 14 Dec 2026 16:04:44 +0000 (GMT)
Received: from osiris (unknown [9.111.82.64])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:04:43 +0000 (GMT)
Date: Mon, 14 Dec 2026 17:04:41 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: Muchun Song <songmuchun@bytedance.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-mm@kvack.org,
        Luiz Capitulino <luiz.capitulino@linux.dev>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        stable@vger.kernel.org
Subject: Re: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Message-ID: <20261214160441.13377A02-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261213033405.3936029-1-songmuchun@bytedance.com>
 <20261213174714.10198B51-hca@linux.ibm.com>
 <23864DA4-A3E5-4AD0-88EE-2A424EB28341@linux.dev>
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
In-Reply-To: <23864DA4-A3E5-4AD0-88EE-2A424EB28341@linux.dev>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: txzWkemwYwULhlPAFwOq08QX05BX_iga
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b2013a0 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=dUeycqnbWBjLxPCKCkMA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MyBTYWx0ZWRfX3bZ3KcmUGZaO
 kg2HcKb0JovDpxGZl74Id9Aeanzy7M4lvvmxeKtqqXMhmSXX32dLpuVjLkImhuwiHMZlPtLrNDT
 LBs6SHZjpATyWsmU9MjFyMU3vgycEf7ioBd0tyImJLTsZJUHsB2lrcgsKAYYP8ANYCXzB5ZVnUd
 5SDkz2HyRQEhLHOnVP8TfT+tPH7MgjNcQMRnsiOzMfJ95vk6X+82lsGmaw8ojcCa5jx9w1V/zhZ
 1ei6ZJvJBOW739SZzGlKtlienqEEM6FKVwbzGlJPK2zevzaHmw4oxBjrDgnVUesxUvgyAMCNoS5
 hzWgm6rn3m6Y7pvwDqrckcAh3usfKXqCBDyO0cpx5Cs9gJ8FCMKNCaevoCHhT1MxWyuq309hdfQ
 uH54E4ihgDjUd2sWgRZjGrDwpJg4Exnm51KyoM1sQq2qpeo2HsjSOX2gBR+m9JyNpRWK7cddFCw
 /TO8JOHAsP2X5DEmOMA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MyBTYWx0ZWRfX5EgG6j33l9ky
 Ch72sWkMF/xRMFoHJiuNdK8VXH3y2405nnSPD3Ha8Lc/W4lUUaRxEA5mzluO+Opyd7B5kJ8LTA5
 G4F2gw/uFK4GPdGk09n5PRV+lMrEQf0=
X-Proofpoint-GUID: txzWkemwYwULhlPAFwOq08QX05BX_iga
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140063

On Mon, Dec 14, 2026 at 04:33:08PM +0800, Muchun Song wrote:
> >> diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> >> index 56da819a79e6..32a13d6d4358 100644
> >> --- a/arch/s390/include/asm/page.h
> >> +++ b/arch/s390/include/asm/page.h
> >> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
> >> #endif
> >> #define ident_map_size vm_layout.identity_size
> >> 
> >> +/*
> >> + * The identity mapping and the vmemmap only cover ident_map_size.  This is
> >> + * the maximum physical address for which the kernel can create struct pages.
> >> + */
> >> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
> >> +
> > 
> > Ah, just replied to the other thread. But I think this should be
> > max_mappable instead. Guess Alexander can adjust this.
> 
> I honestly don't know much about the S390 at all, so I'm going to leave this issue
> with you. Does that work for you?

Perfectly fine, nobody expects to fix s390 breakage from you. That's up to us.
Thanks a lot for your help!
