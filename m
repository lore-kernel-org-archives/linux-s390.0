Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649889;
	b=0cR08ZCPFabUzztllptzWtO7tI2yV80ReiyTuavj8tSffHAGR9nynwDJgMOZRJf2Gy4A
	 ECPaKfBrvvEUPi7SZRJ/JY/S8PEiDd59X7/+9ahCIi3Vzvuu2EuKh1pF4ef06VkipQEYu
	 sE2jgt6NYdSMlG7EwguUuNCuiPNq3TWu9XYhzffA2OQEB78Ow/4Ln63hQkLcOzRJX6crO
	 WJn6Z29N0cyLJPCTQ2SrrU0ji3wTGbnSGgNjpxxyN3YwyB/SzswXPACs9Oo32+155VPQt
	 ReuJbYO6tIAw/PXG7nlcf7GTUROzZp0KYSr8dG95wL776BsfaKiua9TZE8VCZWyy/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9MTU51bQwXY9fbOO9ajPGV0wLEA8JgzU9d/5thHO0F8=;
	b=Sl3LBbyi6yioR78jwjdIQyTPU+1F5Ym391kmEI1UIlVZb2HQN5RUOLixSNfqwMoMl8uQ
	 EefkhdSCAcTsZXfGaC+l1ZjM+Hka2BsiRfHiEo294OBXpC+k7AxSldMDaZsBH3tQUGZht
	 joh7v4sbRgLlAKHrdTJoyPMDgjD+dTFcm9GKyB7aDHSO0I4Ex/yreAqcNtldIj6qcT7pJ
	 ULIUtQHVDy9sW2vtOxX9y3FsEwu62ys3/FdWnJ++RWjbDwN/DYupzlDDf6cR07H4SzCU2
	 2UGIFRcPuo+s8zWlTXdi+IrkJWit2I5VnvaWVpWYm1b/cCftKJ4Y9jXxrp35SiogAAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jVNXNZZk;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3BF606A31D;
	Mon,  7 Dec 2026 13:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C3BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jVNXNZZk
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUO4G266352;
	Mon, 7 Dec 2026 13:24:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=9MTU51
	bQwXY9fbOO9ajPGV0wLEA8JgzU9d/5thHO0F8=; b=jVNXNZZkcb76ZUzWm93tgf
	lJj4MehLV/phE5r1U7v0XJsk23e/OGjDVeP0CVMSJ05RMKdxChbyqxrwXcO1bgRQ
	E2L8OWoz0awz8QXlI1gpk5XhHeMwYbWnvD3KL4TbcJZHiRly0mEbRIgbLHBbd+Tx
	rHQXtrZ9KQxpoS5RsPJ0MZMJd1EpNzFAfZ6v32Bx8eXaH3ZDwE1Hunt4mf5QP6gz
	WY7Xo90V71hULMRvDf5oxiv9UayHTFTWQ0sh7XHEgiwAddGVZCpoZCOLBG0pFx42
	zPzC9Z2SOjaDsV4cZk9lhFmsmNr53HIQtPUUQavLLGaN+DY4UUkh1H8QSQ+0nThg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qgv29-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:24:46 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYFnD1242985;
	Mon, 7 Dec 2026 13:24:45 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gw209-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:24:45 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7DNogb61473256
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 13:23:51 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 781BD58066;
	Mon,  7 Dec 2026 13:24:43 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5BA5858062;
	Mon,  7 Dec 2026 13:24:42 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 13:24:42 +0000 (GMT)
Message-ID: <ffbcedf4-ba6d-4bd5-9ae5-1abec588793e@linux.ibm.com>
Date: Mon, 7 Dec 2026 14:24:41 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [kvm-unit-tests PATCH 0/4] s390x: sae preparations
To: Janosch Frank <frankja@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, imbrenda@linux.ibm.com, thuth@redhat.com,
        nrb@linux.ibm.com, marc@linux.ibm.com
References: <20261207100640.826596-1-frankja@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261207100640.826596-1-frankja@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: EhqMAyfP-3yBTVC372qJuBP2vcYyy81o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX+slxdOKeZxkw
 ARblPdPMjqpgKcFje+/XUY+6xThfjY5CYbM2O2auT0ohM8h0gIA6f/aIdnqFZXwVOYwsdDrRmZL
 Sf/tJWTIkTMrDBxps4BdZYw7pyIA+WfkoFf5KygzNN36JIdRawg1X7KV4nZrQJ96uotgEGr44xX
 GSREiM9eC3EAxz5R8hu5rymYSGzW+Jb6ruqtjIiob+wMr1igWX1BzPeJV3vNEWsEIa5xyoQ7oW9
 MaOJpehBX7cajW/YeeISPA+R0fm6OG+y8njPbtdwks1wESMz5N0jja1OKQngLgPucBn2paSELZS
 l00xXfh5pu7i0avzZmAfJu8Ro2o2jWkZRR1KGTjuf6EngEg5PLav+cSJHzxJGhnODnFmMudGmn0
 6A9pdJ7l7d4AehRsMZXAdzK+VMDwVZpaB+b1souVa/9SKE7VXrZo375vpSb9k+2PZatSsUqGorE
 c3lVCOTuZX0Z/1aJDRw==
X-Proofpoint-ORIG-GUID: EhqMAyfP-3yBTVC372qJuBP2vcYyy81o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX9FxQy3tYpuHY
 e6avoR+YKVWIrznzIcQ2N/0RolbISj3afnFFz+AYzmCx4VjbcglBAoJMR5/+9dYjnbJADzlt20c
 swb4TnCzjqT4ovCqEo8Wu0AFxq5di74=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16b39e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=Ynt8pzqysc_desSTYsAA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070041

Am 07.12.26 um 11:06 schrieb Janosch Frank:
> Preparations for supporting two flavors of virtualization: sie and
> sae. Each snippet arch will get its own directory and library. Please
> note that PV is s390x only, so there's no arch prefix for that.
> 
> In addition this patch set contains two build fixes that came up when
> working on the build system in order to move the snippets.

On what tree does this apply?


> 
> Janosch Frank (4):
>    configure: s390x: Fix out of tree snippet builds
>    s390x: Fix loader script generation for OOT builds
>    lib: s390x: Add sie into vm related names
>    s390x: Move snippets into arch specific directory
> 
>   .gitignore                                    |   6 +-
>   configure                                     |   2 +-
>   lib/s390x/asm-offsets.c                       |  16 +-
>   lib/s390x/interrupt.c                         |   4 +-
>   lib/s390x/sie-icpt.c                          |   2 +-
>   lib/s390x/sie-icpt.h                          |   2 +-
>   lib/s390x/sie.c                               |  20 +-
>   lib/s390x/sie.h                               |  38 ++--
>   lib/s390x/snippet-exit.h                      |   8 +-
>   lib/s390x/{snippet.h => snippet-s390x.h}      |  87 ++++-----
>   lib/s390x/snippet.h                           | 183 ++----------------
>   lib/s390x/uv.c                                |  10 +-
>   lib/s390x/uv.h                                |  10 +-
>   s390x/Makefile                                |  38 ++--
>   s390x/mvpg-sie.c                              |  14 +-
>   s390x/pv-diags.c                              |   8 +-
>   s390x/pv-icptcode.c                           |  10 +-
>   s390x/pv-ipl.c                                |   8 +-
>   s390x/sie-dat.c                               |  16 +-
>   s390x/sie.c                                   |   2 +-
>   s390x/snippets/Makefile                       |  35 ----
>   s390x/snippets/s390x/Makefile                 |  35 ++++
>   s390x/snippets/{ => s390x}/asm/flat.lds.S     |   0
>   s390x/snippets/{ => s390x}/asm/icpt-loop.S    |   0
>   s390x/snippets/{ => s390x}/asm/loop.S         |   0
>   s390x/snippets/{ => s390x}/asm/macros.S       |   0
>   s390x/snippets/{ => s390x}/asm/pv-diag-288.S  |   0
>   s390x/snippets/{ => s390x}/asm/pv-diag-308.S  |   0
>   s390x/snippets/{ => s390x}/asm/pv-diag-500.S  |   0
>   .../snippets/{ => s390x}/asm/pv-diag-yield.S  |   0
>   s390x/snippets/{ => s390x}/asm/pv-icpt-112.S  |   0
>   .../{ => s390x}/asm/pv-icpt-vir-timing.S      |   0
>   s390x/snippets/{ => s390x}/c/cstart.S         |   0
>   s390x/snippets/{ => s390x}/c/flat.lds.S       |   0
>   s390x/snippets/{ => s390x}/c/mvpg-snippet.c   |   0
>   s390x/snippets/{ => s390x}/c/sie-dat.c        |   0
>   s390x/snippets/{ => s390x}/c/sie-dat.h        |   0
>   s390x/snippets/{ => s390x}/c/spec_ex.c        |   0
>   s390x/snippets/{ => s390x}/c/stfle.c          |   0
>   s390x/snippets/{ => s390x}/lib/snippet-exit.h |   0
>   s390x/spec_ex-sie.c                           |  14 +-
>   s390x/stfle-sie.c                             |  14 +-
>   s390x/uv-host.c                               |   2 +-
>   43 files changed, 206 insertions(+), 378 deletions(-)
>   copy lib/s390x/{snippet.h => snippet-s390x.h} (62%)
>   delete mode 100644 s390x/snippets/Makefile
>   create mode 100644 s390x/snippets/s390x/Makefile
>   rename s390x/snippets/{ => s390x}/asm/flat.lds.S (100%)
>   rename s390x/snippets/{ => s390x}/asm/icpt-loop.S (100%)
>   rename s390x/snippets/{ => s390x}/asm/loop.S (100%)
>   rename s390x/snippets/{ => s390x}/asm/macros.S (100%)
>   rename s390x/snippets/{ => s390x}/asm/pv-diag-288.S (100%)
>   rename s390x/snippets/{ => s390x}/asm/pv-diag-308.S (100%)
>   rename s390x/snippets/{ => s390x}/asm/pv-diag-500.S (100%)
>   rename s390x/snippets/{ => s390x}/asm/pv-diag-yield.S (100%)
>   rename s390x/snippets/{ => s390x}/asm/pv-icpt-112.S (100%)
>   rename s390x/snippets/{ => s390x}/asm/pv-icpt-vir-timing.S (100%)
>   rename s390x/snippets/{ => s390x}/c/cstart.S (100%)
>   rename s390x/snippets/{ => s390x}/c/flat.lds.S (100%)
>   rename s390x/snippets/{ => s390x}/c/mvpg-snippet.c (100%)
>   rename s390x/snippets/{ => s390x}/c/sie-dat.c (100%)
>   rename s390x/snippets/{ => s390x}/c/sie-dat.h (100%)
>   rename s390x/snippets/{ => s390x}/c/spec_ex.c (100%)
>   rename s390x/snippets/{ => s390x}/c/stfle.c (100%)
>   rename s390x/snippets/{ => s390x}/lib/snippet-exit.h (100%)
> 

