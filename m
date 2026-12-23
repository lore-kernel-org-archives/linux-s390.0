Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009182;
	b=pogXJO/80T59RhAYBIeSxIGnM8cOCMIoql79Df1ArOjxyb07m+CoRxP/ZpPz6nuqboPM
	 cTqHuJ5TxSiJqu+O59vDTzvpO++ZtyvkwJsfD3YSRytPaAjhievoz+xEYJYamShDnw2M3
	 b90HW88yDQICwE6F2SU1D9kNA/pyLkNEWIj6UqIr8uMS71jru5je11fOi83sZRuptOqsM
	 H/Gb6ELDjsKeBFAxp/OxGVVTEtwtpZEWF224M05TNy7NzJg3RtRnl/K2k25BWQqHNHK+G
	 OLHjAS2f5EOPMoxuokHs+4mBlOnXHAqm1S5gxZ8bOo8yvjiBgKjKXpjkiZTOARW2yyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p6GX5UD8P+myDprSGbswRB7K0WHC/JasIcj7vFP6rR4=;
	b=3NGdiZgZvQJfqnxFcr7p/NgWn/6DhmYvbGa8iNlrAlWHVhDzx59vUSInTRot5cYI9yiz
	 DNjpXa4B8sOu8A51kPZXdrVBDd9NDOCwk7PPFxCVHp+o29nPC91sDIShDA1BfYEzubBJi
	 JwldLpW26QabmH1ChHlJu0mHg+nSaYZrEXEACo2ojJwwTwtSzrHGIckS33ddCirtd5hLu
	 h0yYhDwE98gQprGEA72LxfJVg9V6F7ifuedjSh/aRs13QoRC2rpesxJCGGWcp7J2EFM80
	 9NJXO91alQDDLPNzD0HxQRJ+wIbeMIEm9pDScETqu2mbMHx84UhlNLsC0cf8LRrDWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h5Q1jO+a;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C651606A31A;
	Wed, 23 Dec 2026 06:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C651606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h5Q1jO+a
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41BQr2511527;
	Wed, 23 Dec 2026 06:59:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:message-id:mime-version:subject:to; s=
	pp1; bh=p6GX5UD8P+myDprSGbswRB7K0WHC/JasIcj7vFP6rR4=; b=h5Q1jO+a
	WrSIA1Jns+ojP/snRQdM7lg/0kZT4xXjqJxlMdWSlyOAhz0EsKB7gAEQA3FD08tc
	7wtYDf7ZYney5bzfGQ6og9eoin5Bq7nMUf030mSDZVoOYAIxVVVQomrp3ajxMcpV
	bHj+Fe6q8+Vdk9j+KBtyzzPvLgqXQOFkCqjE7XDpfrkeMYBJNf2e0dy0MnTsJ0Z1
	Nv3ZTid5dEv1E/wihwJsOuxcbLhJxqp72x8fC/43ru5BtLT+bdeMH8m+IAuWa4/H
	iplQ4IyD90dgPp6ouA9cAmFbeVFnin5Ansr80AUR/1Y66nZdzcfsII8BLR+ZEFFw
	9/xMkmavxmMy5Q==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5967f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 06:59:40 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44ODu639840;
	Wed, 23 Dec 2026 06:59:39 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vgvbt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 06:59:39 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN6xbrI8520660
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 06:59:38 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A3F55805C;
	Wed, 23 Dec 2026 06:59:37 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A138F58051;
	Wed, 23 Dec 2026 06:59:36 +0000 (GMT)
Received: from tuxmaker (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 23 Dec 2026 06:59:36 +0000 (GMT)
Date: Wed, 23 Dec 2026 07:59:30 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] more s390 updates for 7.5 merge window
Message-ID: <20261223065930.3711947A74-agordeev@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMyBTYWx0ZWRfX87EJ48lv6T0r
 r2URjCVTsWnOnpO628aqonQ5u0KQ9MaR+pq9BU9xQdkM5DHStuq1s6KzxmQbjFSeCJesNaJc44K
 lc0wDUwR2GhiM789R/aPtsL7AcnUO9c=
X-Proofpoint-GUID: 9jAgj8UBvSYcdCwnvDTsEEPxEE9baTOx
X-Proofpoint-ORIG-GUID: 9jAgj8UBvSYcdCwnvDTsEEPxEE9baTOx
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2b715c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=Fbv_u0WywsHISnJRZfUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMyBTYWx0ZWRfX0MNUKfnOilqO
 wHVJc/A/ikY9Y3LHjajMbbKq4jZ7rauTV6uFv7WImUmBgkJd0quwHlvUvTlyAeMDZK21wLoD/9X
 IqJ/gMMYAYierzOLq+8k60cDp1VHufEF1DFhTBS11+7P2zGau+PCdnCQg8Afvmew2BLVOq7ZYYJ
 2Hu1W4JqWAY3BEtMIdi1bQxsLBHto9vRwt3JUWkI9h5Yo2Aj4c2XlcvMb4t7OsMnZpnFL2QLU36
 SlAhOAQ08TL7tooKs1JmkXDidxNb5j9sPTCgKgcqOqsstoPq3XxuNesPCaUACTL6+039ySmYxnv
 2HexyTLpjDM1omtGt7n5DeWPskAZeS/DZNPA2xtprRwkA4eukdD3jELPyfv/ip4wXT3LcWqLdr+
 fA3jQjGne8YToVr1azTejRTQDAFyfPI0+UnHjUgIv5AfeYGAupLByrVOxLU6RuAAuGF4yo/GLj/
 RC9O9N3XWQgl1uxdRiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230023

Hi Linus,

please pull more s390 updates for 7.5

The kernel/crash_core.c change went unreviewed by the kdump maintainers.
It wraps the CMA_DMA_TIMEOUT_SEC define in #ifndef so that s390 can set
it to 0. I dare to suggest this and the documentation updates are
trivial changes.

Thanks,
Alexander Gordeev

The following changes since commit aee620dc02f186333d9bf7b7f752ed5932a05200:

  Merge branch 'static-call' into features (2026-12-15 21:55:19 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.5-2

for you to fetch changes up to 49d56bdc3eff83b6810944008e782f343f347b63:

  Merge branch 'cma-crash' into features (2026-12-16 08:28:46 +0100)

----------------------------------------------------------------
more s390 updates for 7.5 merge window

- Enable the generic crashkernel CMA infrastructure and add support
  for crashkernel=size,cma to reserve additional crash kernel memory
  from CMA

- Pass the crashkernel CMA ranges to the kdump kernel in the
  previously unused parmarea padding when it is loaded with
  kexec_file_load()

- Replace the decompressor's single usable memory limit with an
  array of usable memory ranges, intersected with online memory

- Let the kdump kernel use the crashkernel CMA memory above the
  crashkernel size as additional memory and exclude it from the
  dump. The regular crashkernel reservation then only needs to
  hold the kdump kernel and its initrd

- Skip the generic CMA_DMA_TIMEOUT_SEC wait for pending DMA.
  On s390 that wait is unnecessary, since all in-flight I/O
  is terminated before starting the kdump kernel

- Update the kernel CMA documentation to cover s390

----------------------------------------------------------------
Alexander Gordeev (1):
      Merge branch 'cma-crash' into features

Mikhail Zaslonko (8):
      s390/kdump: Enable crashkernel CMA infrastructure
      s390/kdump: Reserve crashkernel CMA memory
      s390/kexec: Pass crashkernel CMA ranges to the kdump kernel
      s390/boot: Allow additional usable memory ranges
      s390/kdump: Exclude crashkernel CMA memory from vmcore
      s390/kdump: Use crashkernel CMA memory in the kdump kernel
      s390/kdump: Skip the crashkernel CMA DMA wait
      Documentation: kdump: Add s390 to crashkernel CMA

 Documentation/admin-guide/kdump/kdump.rst       |  3 ++
 Documentation/admin-guide/kernel-parameters.txt |  2 +-
 arch/s390/Kconfig                               |  1 +
 arch/s390/boot/boot.h                           |  3 +-
 arch/s390/boot/kaslr.c                          |  4 +-
 arch/s390/boot/physmem_info.c                   | 65 ++++++++++++++++++++++---
 arch/s390/boot/startup.c                        | 32 ++++++++++--
 arch/s390/boot/vmem.c                           |  7 +--
 arch/s390/include/asm/crash_reserve.h           | 24 +++++++++
 arch/s390/include/asm/kexec.h                   |  3 ++
 arch/s390/include/asm/physmem_info.h            | 63 ++++++++++++++++++------
 arch/s390/include/asm/setup.h                   | 10 +++-
 arch/s390/kernel/crash_dump.c                   | 52 ++++++++++++++++----
 arch/s390/kernel/machine_kexec_file.c           | 10 ++++
 arch/s390/kernel/setup.c                        | 20 ++++++--
 kernel/crash_core.c                             |  2 +
 16 files changed, 251 insertions(+), 50 deletions(-)
 create mode 100644 arch/s390/include/asm/crash_reserve.h
