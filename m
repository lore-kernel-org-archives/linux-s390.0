Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259782;
	b=hMUGzt+5pwrBsoFrLg91RfKJKYZyWHrO7JC831lopQStUjRRPzLvbbXdrOpN3FJy8PCr
	 fMI/qcVtlCoADAm96T1m1EJJV2fkj5BiOkwX5LzqyvXmyW+zMX9jY9mrruhLFnGrsjywc
	 5PBFgdV+WTWUVNtluNuPPRdtn7VGCPDZvgRQpT1wC1YU/GGhRtYlLeUCZ3D8rwMvZv3au
	 X1RY3RFPcVD0THcPS8Oi6hsihBCl3ssFVIwl2Jx0hZfS31CkiHK2IcYIu3gVx/97OnSu2
	 AXOzaxUESfJWzg6PYGeMdoyjDhjEBQxfJBqX4bg6ZXAxfixPyBA0XaOB2svTydadbzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259782;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qe279blb6kW8Obu5EeL1DxWaBMggP1aUu8eK8Aph7v4=;
	b=Uu3vlifGd2kipP7OPcgC8Bft/dcFlH6ttfV7LcBheOj8YA9ci90L8nz4fGvm46eLAoNt
	 5p3Aq3i1U3veU7vfeCobs5a2qlefiCGc5tuRZRt9CsQqP/CgMxw8q7Mxr2rrnr/udC/er
	 Vi0RwXbovJCU6VKy8Z6cQITRtnlCw5k3VJp6br45nBVdtbDGkzQNB5agXOpdPQq/23jFM
	 S3UmjQZ3OrfdHCOrBA6WbZ1riQj08Y3sHOgpJpB2S4146O3flXv+m6sRRQRiaEca8pcoQ
	 Ho4aQUfzAdiTgS3TdS8U7jNUcG3uhCHHp8bNSzm3fup+KbFIRZpoKKYkDEEO6XE+cDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bz9eRKzX;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EECA6073C8A;
	Mon, 14 Dec 2026 14:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EECA6073C8A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bz9eRKzX
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEE0gYC541352;
	Mon, 14 Dec 2026 14:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=qe279b
	lb6kW8Obu5EeL1DxWaBMggP1aUu8eK8Aph7v4=; b=bz9eRKzX6rA6SnUQa/V+dG
	TKkK56lx2u/v1o2jee6aztCSauRhxLPGDmLLL21NBqjLDyc353iOXLC6ie1EolWG
	DZjP19u5KtfbRnR/nyv1BlJR/sxo9Q5VSKNggjNS7nJQrp8LqhY2J2EiZQb/apXp
	gfgryndYYVWIuf/5H06MXlBQOzVbywHgYoWF2AfmiUabr4WpnrAUAu2yH94qYB5p
	lAylXShKSGQoHsHfujOs3FbIKFnfk1AZ6mVAV/HVPk1+ITcnw9SAdd++yKkYNV4z
	t883AZn30ai1lzqPMBm6zj5ZtY9YsQzad6k7wF5gmT4mnwyzYtlnBpY8DNzpRxmA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfha8m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 14:49:36 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDnMXH2418439;
	Mon, 14 Dec 2026 14:49:36 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjnb7d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 14:49:36 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEEnZx433882744
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 14:49:35 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0370858062;
	Mon, 14 Dec 2026 14:49:35 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8A0F55805A;
	Mon, 14 Dec 2026 14:49:33 +0000 (GMT)
Received: from p-imbrenda (unknown [9.68.31.243])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 14:49:33 +0000 (GMT)
Date: Mon, 14 Dec 2026 15:49:31 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org,
        Janosch Frank
 <frankja@linux.ibm.com>, linux-s390@vger.kernel.org,
        Heiko Carstens
 <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>
Subject: Re: [PATCH v2 3/6] KVM: s390: Properly unmap prefixes when moving
 or deleting memslots
Message-ID: <20261214154931.7e11204f@p-imbrenda>
In-Reply-To: <eccf5503-0226-41a6-95ce-ed9ea4e780e7@linux.ibm.com>
References: <20261211141911.286908-1-imbrenda@linux.ibm.com>
	<20261211141911.286908-4-imbrenda@linux.ibm.com>
	<sashiko-outbox-263729@kernel.org>
	<eccf5503-0226-41a6-95ce-ed9ea4e780e7@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: rGdmkfKLY4Dtf6Hny9TSMABpC53plKyO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX6Krwwacm3CVJ
 jeW3FAF/GHQh3tQW4c57Q3KO8IjylcIFrZHl8s4RibZhIZvdVWgX2pnmxj9bh3QvRo8Qpr3DIR6
 +XAB0ddUyRqP64bYQ0J5wx42v5FHMoE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfXxg5QdK21YV0C
 UhWmB6ndgpjxUEo1dlUUvwo33UIliGtJnaBAXi4sMZAADr2lv89Nn0e44UoOez5/TYWX5RHENRm
 l8IdkMrdZf3+Y+riocKivZQHM+UCwmzCVW18EOKxukz8McgnNfPrE58cuytbjHelngHAwzgLpkZ
 /T+LG8fo+1jLLSGLI9HpgkWcHVvyTz5VuP/r6StipzN2vebmYjw01x2jWUwYfaE2dtKyCjrkvLv
 ojHDX0uZ8Vp7BbloWzd/zVeS/MsEWNmIaGuAkDBcrHaV/lKPajAMSp7zfJHWiuw0WbyqGBrKbOa
 jMDQqLagXRhWhxH+mhImWYLqmxm7YF1iUAKmeNrxj9KwZqb0pwSpxeGav3qLEGbRo1xEBne2av+
 BcZZTUwtM46hOkJDntB16OZYjzMDR1BJ/VQZWXOTaZPDWA+co3WyYVqOofCFuJssuvj7i/JAcf3
 mDY7MDI2qv1Bt78PfwQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b200200 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=VN7H5pWNrO7fOptDdcwA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: rGdmkfKLY4Dtf6Hny9TSMABpC53plKyO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140057

On Mon, 14 Dec 2026 15:20:25 +0100
Christian Borntraeger <borntraeger@linux.ibm.com> wrote:

> Am 11.12.26 um 15:48 schrieb sashiko-bot@kernel.org:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] KVM: s390: premature prefix refresh causes KVM_RUN -EFAULT on
> >    KVM_MR_MOVE  
> 
> looks valid. Can we maybe do somehting like  x86 kvm_mmu_faultin_pfn() and

it is valid

> retry on KVM_MEMSLOT_INVALID? Probably too late for 7.4.

I was already working on something, but I need more time; this was
just a stopgap for 7.4

up to you if you want to take it, or wait 7.5 for a proper fix
