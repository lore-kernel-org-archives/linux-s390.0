Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638023;
	b=wAtBPuwWNsN2gk1XNkC7W7QDsTxWJMr2YQ4Aa+SRaptB8+IK6lXTviMjHMLapLt0q1xk
	 Mv7gzq+at6eZ7JU2blv1Mw1A7HF8qqC7GRY9Kq4DbmuLdzmbulC2x0/+RQqZN0xaSx8Zv
	 t4BGHVP/Z+MZjxwPanb+EJLud2qGBeuDlzdgOclv8Utf9zeTEDrH+39NbQbb+XByYMtlE
	 DshHs+GHE5/4obn2uYsN2yWeSNKddYNSe8Bw0l3LSL5jOZafnu/DQQ8uBnakUHYFZuN4U
	 UmOghpURHeIB1FLkJQdI8g1lrL6+C2y3t0f1b+TEafAec0h9xphjd1sK/5+OnpqhewQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638023;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XLhX1UdCoqMp5qkBh4i5zlh6DIzc4Mj0ue84eG6BQ9g=;
	b=nL19DH7WAOnVuQhOvwxUKazhG9RKZQrPKjUIFXzVy4PzVU8I3imGbks8Ufu5jcCWHiWI
	 y1ymHLg9Ba65nTXJ+YW8cAhFgF2WrpB41TCQFKzGMIyzfJgGaG1XAm0TE/lHerLM/j7+g
	 UVJczjp/WozIv1VLtJZv7RmLyKjp3i4DWJYq74Zgo3N6INnAxXYzXcP581SZL7KJLxvP5
	 uI0j3HOEl2skFENRFybIUse6CroQ18KZV+q4U6w0Si0gCByFDAMWwHnmS31sl16xXTDri
	 3QNRLzATHJm33PXKmAKwRZYhKOM+EMEj6ecjS7Q3QXIwdFXRa0uJvnOUy5TwWUMPxNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bIWRapVL;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580B9606A31D;
	Mon,  7 Dec 2026 10:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bIWRapVL
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770A551624568;
	Mon, 7 Dec 2026 10:07:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=XLhX1UdCoqMp5qkBh4i5zlh6DIzc4Mj0ue84eG6BQ
	9g=; b=bIWRapVLSz0XA3el8iCkugdp6giFV52/oJaOF7MbxTWwFWbN2M3x1oMpj
	L/lNJL4ozJBjJVopwA6oN/2rGxhsZ3WRcU7fEZtFLRbH/NEJ1A1yN4EyEF9AUP2R
	Z3lv0uuVdpSvWF00H85W/rvrDzct6oc5iq2Lu5gyuju5MrUSjxzWEF+sBKuewQ+3
	FfxIQvrs5M6Jc/ErtpQjZ0ND4lrrrJl0pr3HC+kmo/Wthj9xdBeJUuypgdx7jYXL
	BSFitOoqfjLntRgyOeFFGiG16Jo+eCd8TC0Fm4mfiTrHF9kdHDpAmLM0kRPBvLTD
	glgko5xY2zHLqVD0vHktLRf6N31BQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca430823-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:07:00 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nHWa997309;
	Mon, 7 Dec 2026 10:07:00 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gvexf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:07:00 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7A6whu7865186
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:06:58 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9115C58059;
	Mon,  7 Dec 2026 10:06:58 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 41BF65804B;
	Mon,  7 Dec 2026 10:06:57 +0000 (GMT)
Received: from b46lp25.lnxne.boe (unknown [9.87.84.240])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:06:57 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, imbrenda@linux.ibm.com, thuth@redhat.com,
        nrb@linux.ibm.com, marc@linux.ibm.com
Subject: [kvm-unit-tests PATCH 0/4] s390x: sae preparations
Date: Mon,  7 Dec 2026 10:06:08 +0000
Message-ID: <20261207100640.826596-1-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX7KUBtJr0teVc
 BsK/WZjT03fWeEIu3XNUMHo6AuAZyeDNisX6jTRg0H4YSYIBLce7UWH6Teh7cWw+6JyF3UFSooh
 3QU/uwVxyD4jp6rxNHF4nbHjzezAxnB/Wc0+c2JnC7b7y5oku8A5UIcX+CKefyrDjFxGgd0TcQl
 tl7uEXVmr1vUMD44QtapcbrOsJ/sSKF/0ZcG2YA6zBWoPlQV6JmeNwOWmUfYg84Lx6jzzxOBhQb
 r3OaPRLyhdTkpukqP5koze2pvQBg0361pFChEVYBvefLw8VmzpztLa8Ktu0Vux0MDTFCfpdkC2d
 XHla5iJAbj7UD+VsJoypXzCLs2AQlJhf+QfXdt/GMnXbDVPM2ZWjDERdJDgmFB46Vy/VoLS1w3l
 RHajqjxD+Et2fsyyBKUq2t7F4krJ77Hv9X+skSuAopSnALR/xOdCEARoHUDgRLqhILUR6c2pPeY
 CrC75UvK72XHwf4vI/g==
X-Proofpoint-GUID: d8KjiFmvpb3VzDlG0mxJzR6-R-du_NUx
X-Proofpoint-ORIG-GUID: d8KjiFmvpb3VzDlG0mxJzR6-R-du_NUx
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b168544 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=3B7M3gFqeL8KkpSuQ8wA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXxT8zhLvEDGQy
 eSAM66n/jHwIspBwlC0OPJ9Jj9Zom1kfxrT8+OhqCwW8Gn9CrMTr9GFAc07Abz0hSHVQDj9jB3S
 LNta8ZJSMCLIQ73Gj8lUP6NxV79LE7E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

Preparations for supporting two flavors of virtualization: sie and
sae. Each snippet arch will get its own directory and library. Please
note that PV is s390x only, so there's no arch prefix for that.

In addition this patch set contains two build fixes that came up when
working on the build system in order to move the snippets.

Janosch Frank (4):
  configure: s390x: Fix out of tree snippet builds
  s390x: Fix loader script generation for OOT builds
  lib: s390x: Add sie into vm related names
  s390x: Move snippets into arch specific directory

 .gitignore                                    |   6 +-
 configure                                     |   2 +-
 lib/s390x/asm-offsets.c                       |  16 +-
 lib/s390x/interrupt.c                         |   4 +-
 lib/s390x/sie-icpt.c                          |   2 +-
 lib/s390x/sie-icpt.h                          |   2 +-
 lib/s390x/sie.c                               |  20 +-
 lib/s390x/sie.h                               |  38 ++--
 lib/s390x/snippet-exit.h                      |   8 +-
 lib/s390x/{snippet.h => snippet-s390x.h}      |  87 ++++-----
 lib/s390x/snippet.h                           | 183 ++----------------
 lib/s390x/uv.c                                |  10 +-
 lib/s390x/uv.h                                |  10 +-
 s390x/Makefile                                |  38 ++--
 s390x/mvpg-sie.c                              |  14 +-
 s390x/pv-diags.c                              |   8 +-
 s390x/pv-icptcode.c                           |  10 +-
 s390x/pv-ipl.c                                |   8 +-
 s390x/sie-dat.c                               |  16 +-
 s390x/sie.c                                   |   2 +-
 s390x/snippets/Makefile                       |  35 ----
 s390x/snippets/s390x/Makefile                 |  35 ++++
 s390x/snippets/{ => s390x}/asm/flat.lds.S     |   0
 s390x/snippets/{ => s390x}/asm/icpt-loop.S    |   0
 s390x/snippets/{ => s390x}/asm/loop.S         |   0
 s390x/snippets/{ => s390x}/asm/macros.S       |   0
 s390x/snippets/{ => s390x}/asm/pv-diag-288.S  |   0
 s390x/snippets/{ => s390x}/asm/pv-diag-308.S  |   0
 s390x/snippets/{ => s390x}/asm/pv-diag-500.S  |   0
 .../snippets/{ => s390x}/asm/pv-diag-yield.S  |   0
 s390x/snippets/{ => s390x}/asm/pv-icpt-112.S  |   0
 .../{ => s390x}/asm/pv-icpt-vir-timing.S      |   0
 s390x/snippets/{ => s390x}/c/cstart.S         |   0
 s390x/snippets/{ => s390x}/c/flat.lds.S       |   0
 s390x/snippets/{ => s390x}/c/mvpg-snippet.c   |   0
 s390x/snippets/{ => s390x}/c/sie-dat.c        |   0
 s390x/snippets/{ => s390x}/c/sie-dat.h        |   0
 s390x/snippets/{ => s390x}/c/spec_ex.c        |   0
 s390x/snippets/{ => s390x}/c/stfle.c          |   0
 s390x/snippets/{ => s390x}/lib/snippet-exit.h |   0
 s390x/spec_ex-sie.c                           |  14 +-
 s390x/stfle-sie.c                             |  14 +-
 s390x/uv-host.c                               |   2 +-
 43 files changed, 206 insertions(+), 378 deletions(-)
 copy lib/s390x/{snippet.h => snippet-s390x.h} (62%)
 delete mode 100644 s390x/snippets/Makefile
 create mode 100644 s390x/snippets/s390x/Makefile
 rename s390x/snippets/{ => s390x}/asm/flat.lds.S (100%)
 rename s390x/snippets/{ => s390x}/asm/icpt-loop.S (100%)
 rename s390x/snippets/{ => s390x}/asm/loop.S (100%)
 rename s390x/snippets/{ => s390x}/asm/macros.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-diag-288.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-diag-308.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-diag-500.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-diag-yield.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-icpt-112.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-icpt-vir-timing.S (100%)
 rename s390x/snippets/{ => s390x}/c/cstart.S (100%)
 rename s390x/snippets/{ => s390x}/c/flat.lds.S (100%)
 rename s390x/snippets/{ => s390x}/c/mvpg-snippet.c (100%)
 rename s390x/snippets/{ => s390x}/c/sie-dat.c (100%)
 rename s390x/snippets/{ => s390x}/c/sie-dat.h (100%)
 rename s390x/snippets/{ => s390x}/c/spec_ex.c (100%)
 rename s390x/snippets/{ => s390x}/c/stfle.c (100%)
 rename s390x/snippets/{ => s390x}/lib/snippet-exit.h (100%)

-- 
2.53.0

