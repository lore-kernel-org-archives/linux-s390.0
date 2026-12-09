Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846774;
	b=sp0zgXHkfvTi1afyZyY5Ft2raGwxjuDMAAhfUXgauRNJVAfKqOY8RypwFlfe1mn/rp8Y
	 E+QIfNiR4foRaAFwKI9YnnkYgy5xtf47DKN5ajvnPdptM+nhHIMg4goLEQSWh07ac+Xw9
	 7GyPBChXf85Ep5IALiUu5aH7NmIU/QZImaErYh5R34dm13d4FK1wnJx6iDsFxkWluj4cL
	 tFoR1ph3Vd7D9n034Y18lCGOjycZKFwuI7Cjnu8RBaysOTAJ57VW21Y+lTcEgAiLXfhKd
	 VOdQYSQEyh5owF4x8r6YdYyiUQWBdDheZnEj3REVU+wD1e2m04n1S9zdTvB4r3CnCxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wjBTCqW3kJoxd3iShi12oiAZKTkGPmCBV2mTmWAnAHc=;
	b=uLQ26VrRj0I6hXrsa0cNHYPgbHP1+300Gqdv43lZNgO5ynMPtZKMOJCtR3I6LXEDrhw7
	 UoS8395JcYo/ISzJxoc74Wi2d8iby6f5txsTz9mjFdWu3PvSQlTHPaxs73OVC/0PKwJg9
	 HkTUt/mFvKL2MZFHDWnCZariEYPZJ2aoxQhJb2w++8H+wIrnwP+fEaPXPq6KiBYp0fXhw
	 IUrg/Drb4rGdLNCvLI3PWsCFxNFmcBm9S28h3gI6eSPRrMjPZZ9eEVJEQC6gV6LuAdS3B
	 xQD2AgyylmhGhb0QiaGZ5X9CWFo/jHvFLIc3zu95hQdbFRxRnvUuzNcMkL1nsSLonNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sBdtyGeh;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE64C606A323;
	Wed,  9 Dec 2026 20:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE64C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sBdtyGeh
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FkOUu4142040;
	Wed, 9 Dec 2026 20:06:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=wjBTCqW3kJoxd3iShi12oiAZKTkGPm
	CBV2mTmWAnAHc=; b=sBdtyGehwDdIb94rP7qcbsq7+89gt2dGFLEpgNQAUYTIhc
	X1M7AwoDi1a+jDteCb2lxFkDqjh9x7eNjy11CpZrxHKvzZgC15IDUOpsYlruJf9a
	tSNI62FsG+3iHehEil7Ui4wjgW8cg4wHb6wpJY0xCm0H61GJcTCPIrwLjavSaA74
	X7bysJpQcRAvLY7/twvzBhjkw6Jom7GTzVIQv0B4o4mWlnPvfn6naiFtHx2nnooq
	QU/VAZC/hF6b2z8sYqbmPhuropF0zwlLJTvV+1IrRHmYDl4KCmhXW1oBI1gh8lYU
	7BKeVBAJ7qN8hpzN3Q7+QnPupFWNtCgg5W65AYtg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab45hu3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 20:06:11 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GYQDI1052781;
	Wed, 9 Dec 2026 20:06:10 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6aw99-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 20:06:10 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9K69PV9831166
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 20:06:09 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9EF3858066;
	Wed,  9 Dec 2026 20:06:09 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C01D958065;
	Wed,  9 Dec 2026 20:06:06 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.76.40])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 20:06:06 +0000 (GMT)
Date: Wed, 9 Dec 2026 21:06:04 +0100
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
Message-ID: <26e18341-ef8f-41b2-b9f7-b15446725880-agordeev@linux.ibm.com>
References: <20261209134053.231684-1-borntraeger@linux.ibm.com>
 <002c5063-4882-4c79-b201-fa7c456f14b6@linux.ibm.com>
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
In-Reply-To: <002c5063-4882-4c79-b201-fa7c456f14b6@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX2U8IJrNBKCHn
 KC1e89faPeNyh6aX+BEMLYootvWuHDFU4eSsUbvBXiUkEQm4wsuCLYWuuPr0/HQ9YFVQDbAQ4PO
 86QqxxUCX8+aoBdrSyGd82cAoJLduUn+f6eQpiske4ktE2noX0qJJJxL9WE+9Zfs6P1k8UqwCWY
 1a98enZS2iA3nboaYUadWdrLq/w33G8SQLj17GJR6uorIT2wvz2gJjfMEm5c6vRWpZzoaoH3S63
 CTD0EqzMpekRqGfZOcLuMV8rsxLK1yNBp9w7OSdS5ZNJg++yIEfROCVdc4ID30Z0hgoisRxVUHi
 CszjDguoRmhmqaZTCpaAEKe/3nKhiZrP78uEQjK41j8kMXjXsDLcTAkNm42ZqDnev74+c4IQPVS
 336Xr8DI4QO3o7GjvjMjBY2PVLy0/WU4VQkHFCKslGrjfcKU3CKG+eb9fSdpN3jA2ScHm/q9tRk
 qXhm/4AGpl3wau8EQew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfXwUfi2eVCrq7W
 itFm84y1c6GgJLARoaukKaVewVJv2VdLsYkR/gRNw9iLpzaCc6BjYFbo5fHf1gGJe4e/nYLXPQQ
 Yz8kMF35oIDQbbQgg9o/ZGC76L6a48c=
X-Proofpoint-GUID: AXsvzZcvzXHsXpgglXa3n-rufZhK-4k4
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b19b4b3 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=Cj2O8uZUTQa3cwOueMIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: AXsvzZcvzXHsXpgglXa3n-rufZhK-4k4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090075

On Wed, Dec 09, 2026 at 02:42:02PM +0100, Christian Borntraeger wrote:
> I forgot the cover letter
> 
> 
> Fix cpumf_sf corner case
> 
> This was detected when doing the arm on s390 support. There is a corner
> case with hardware sampling and virtualization exit. This can result in
> a wrong sample (normal kernel config) or a kernel crash (debug kernel
> with prefix mapped at an address != 0).
> 
> Heiko, Alexander, Vasily,
> 
> There is a small conflict with
> https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git/commit/?h=next&id=467dd748916e3ea16dd7a465c6330004cf27e55d
> s390/perf: Recognize SAE guests
> 
> so we either run this via the kvms390 tree, wait after the merge window
> or communicate the fixup.

Is this the conflict resolution you see?

--- arch/s390/kernel/perf_event-conflict.c	2026-12-09 21:02:00.035910414 +0100
+++ arch/s390/kernel/perf_event.c	2026-12-09 21:02:27.945383070 +0100
@@ -63,11 +63,8 @@
 
 static enum guest_type is_in_guest(struct pt_regs *regs)
 {
-<<<<<<< HEAD
-=======
 	if (user_mode(regs) || is_cpum_sf_sample(regs))
 		return false;
->>>>>>> kvm
 #if IS_ENABLED(CONFIG_KVM)
 	if (user_mode(regs))
 		return GUEST_TYPE_NONE;

Thanks!
