Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956293;
	b=1SkTsdmbr8dfiw2wGjs+k2vxjecoXDW2nkwAxOTiWvT5GQcOqZI6Q+yabD6uBeuDz1X5
	 fXlJHwWmvJ4dtd65V3WHPt0548frKYgmRzlwKCuvReZrCaZ4TZtPVViTIIS9IGO527v4P
	 uEkBZu/i06QgnzZgoF6FVPbM+7fWe3+AXpuk2i+IctBL5CFksE4FajqU+27++m5YiNRYa
	 j8Ijt+AVcrAlucPyOBPyaUbIoaiXrInAaVBPI2cnSYDbD21u4Nkce0m0bhfwASAV6wg+P
	 TwpulJLTT/oY+gRDsIjEG1/xwrrdJU5oSRv4EMDkbp7JoX3Vs8hb3PKW8ld0kA1p4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NITWS4VnnlcVjr3M93RCLTsWjCY7XP92335FXhjq41E=;
	b=2OG2tkw8+WrCylCWZV9s6OppehYYaweWg+HqnmTTddZ5gYVpHGEqLoYZs+msZzoKZC4q
	 MWCjHq7YpDfGtM7AoSzss1bdjS2CdrIdYlRT2q4ULxB3MHtEtfLhb4YsgHeo/QMTQNZ1Z
	 btbA4Ir6osuuq+GX284U2ayxWNpbFIwtzEAumBVxTxUruzpFeepV/k3rPJYBKfD/tdJkc
	 CgNO1zveTbiYL55kr9UVe+3vld+6jTMpopK8gJWCdgAwv1eW7afhJ9GH2cVe8zlw6Y6Ny
	 R3JsMmNEd0TYeoL6CEySViy/T3toGDKMwtBnIZBCNUy1B3KxvbeZNuMtGaeBhsmaH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ECK5ptw6;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC85606A31A;
	Tue, 22 Dec 2026 16:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ECK5ptw6
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEUEMR845049;
	Tue, 22 Dec 2026 16:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=NITWS4VnnlcVjr3M93RCLTsWjCY7XP
	92335FXhjq41E=; b=ECK5ptw6X9wYx0In3gbvVOehx9f83dkaCedYSD+DKO7f+P
	0repVnowX7w9YkGV1mzPkDiX2HRci7ZnDa1FQdslPwH/AXkyhsLh8NwIjEfA4E44
	q9lMGV+nWb+UTXmok6YsXDXCVnp1Onav9vvDbI3vFpH/4P9p2sqvKBDy5cYzDm9y
	1IFeNWrKv7DIgkcP7a2yV8Fh6Q6tPFwcf3TzceQ7h4OcD8A8z1pXGU/R1B4NKtbX
	nl7MGyXVjv1/Hc2WvxnC82UOHXmukbJ1N5DlIDHOg2KEoNdKLwsIbcmOkgr7qyKM
	wlOaVsHkDSWcGlZfEvHF4FHsJM9vpijSYem0I7QA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp56swc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 16:18:12 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEMJev138280;
	Tue, 22 Dec 2026 16:18:11 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvhd9c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 16:18:11 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMGHEag20251292
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 16:17:15 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6BA5358057;
	Tue, 22 Dec 2026 16:18:09 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 999DA58058;
	Tue, 22 Dec 2026 16:18:06 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.151.247])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Tue, 22 Dec 2026 16:18:06 +0000 (GMT)
Date: Tue, 22 Dec 2026 17:18:04 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: "Jason J. Herne" <jjherne@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org,
        akrowiak@linux.ibm.com, borntraeger@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com
Subject: Re: [PATCH v5 0/7] s390/vfio-ap: Fixes for queue reset and AQIC
 handling
Message-ID: <35a57ce2-797c-4565-b031-0964fd7ebc4b-agordeev@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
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
In-Reply-To: <20261221195330.160808-1-jjherne@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NyBTYWx0ZWRfX3wT7x0N6uahV
 lxstSqALorBu8UlglEXQMLRzEINUOKp6Dkw30uJjQNwklalXku4qpoDb1JVN9Xq1k2l/+LIw/Mq
 lT3ZbG+Fe+4TZ365bdIQDNyCg9oHO0c=
X-Proofpoint-GUID: ZEGPSVms6TF79aldhj69W4rdeFnaxKvz
X-Proofpoint-ORIG-GUID: ZEGPSVms6TF79aldhj69W4rdeFnaxKvz
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2aa2c4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=ByR2v6qH-nK0WXflcOUA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NyBTYWx0ZWRfX+CFHvbdk2eqN
 7mmLywWxO0bhP0pQmfepWj/9PnS6laxadNG+///6MgxTidHAsPAwwYiT7MKMAv6OyQI62BVLzYh
 ZxLyalN+IGaG1j/GV3qFLyEojp6vO49u2ntc9HEkWYDpComIVa4HK13m41nJy2uk4AcO/vLOY/e
 u0C+mnrfhSwnfANzJV9ecVJeD0ilLCIBMlVMLwbEXu4Ox1Se3R8YOe7RhFEmMgXz+UVahgZBoKE
 6oIFpLYstLXw/EPQvHV3SkLjZFSlbXgF9GJFJIVm48NwjEvNibPVBnZ1ktpdpd3njHAfzYh71qQ
 4AwXTWdqxfrKI2rMs+dvw2y/kzAmBwcntyhMPzK/oLj4rXG4Q1eVY2Ie4uWU9Ot9B3saLyi+DKk
 flhPXz1jRIivMyPYTgCgHkBPnNW/D2lkhb0GSJJmHOPHay47ByTgrWRgz2od/bWAzMswkZpcf5u
 g0DZLwn1VL4pXnuSgDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220047

On Mon, Dec 21, 2026 at 02:53:23PM -0500, Jason J. Herne wrote:
> This is a bugfix series to address problems found during ai lead code review.
> Its focus is primarily reset & data security related.
> 
> Summary of patches:
> - Patch 1: Prevent passing unreset, checkstopped, or deconfigured queues
>   through to guests so we don't risk leaking sensitive leftover data.
> - Patch 2: Re-filter queues when a guest is attached to avoid passing unreset
>   queues.
> - Patch 3: Bound the queue reset verification loop (2s timeout) to avoid
>   infinite hangs if resets fail to complete (rare or impossible).
> - Patch 4: Hold a private page reference on unconfirmed resets to satisfy
>   VFIO DMA unmapping while preventing page reuse/corruption by hardware.
> - Patch 5: Reject guest requests to mess with interrupts for queues the guest
>   does not own.
> - Patch 6: Clear dangling matrix_mdev references and clean up AQIC resources
>   for filtered queues during adapter/domain unassignment.
> - Patch 7: Fix resource handling and state tracking for rejected or
>   non-NORMAL AQIC enable requests.
...
> Jason J. Herne (7):
>   s390/vfio-ap: Prevent passing unreset queues
>   s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
>   s390/vfio-ap: bound the wait for queue reset verification
>   s390/vfio-ap: Hold a private NIB page reference when a reset is
>     unconfirmed
>   s390/vfio-ap: Reject PQAP(AQIC) for queues filtered from the guest's
>     APCB
>   s390/vfio-ap: clear matrix_mdev link for queues not reset on unassign
>   s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
> 
>  drivers/s390/crypto/vfio_ap_ops.c     | 345 +++++++++++++++++++-------
>  drivers/s390/crypto/vfio_ap_private.h |   6 +
>  2 files changed, 265 insertions(+), 86 deletions(-)

Applied, thanks!
