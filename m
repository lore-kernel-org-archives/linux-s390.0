Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402286;
	b=0sgjKJaRM6mJIzSgKYoTcc97yqOFO9iZT6DYnZTwLi0UcCBA2djbiQDprcA7Z41ulajd
	 L0GaJHRUoZ8pxm3/ILOYz4gnMzPyWFxzycjnzvEoA1+EYZXw/ngccj8gAVBgexRTHp0w8
	 kOC3jtkZNyxRQ4V81v0njRn6JXpiMjgM6qV/8bRbjcsSbj7hpTL1LqWMvycNFKIJTvWF4
	 +7OCSiSm9BalWzKxIsBcxl2nfgUG8Ruj+N/rBec1BOyU1+t2CI1q8xfHHvldq9GBwgWWE
	 T+Fo4jw+A8LvR5a95tlbl7xS6sjMIcofYQbsi+1PD7J4GFftRE3XaPN5fKKR42icBLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CEC/5APnPJwOEcuXx3hJqx6HDjVtihgyL6dAn5NduwM=;
	b=QI98kRa5OOo8X3wdSc2gP+O2G87fhzoAfv8A879IogSWqEMM8CYF91vuQ+sPYLnhbmio
	 4Ox3KY26RJVPDgU3/RkNve65BrHx9mxQum7etMPgkzffGb8PHmBnfgi+nFn1jKUowVMOk
	 2vCRq2ONSYFp5BIi8OIjB9b+nipTsmZ767hZwV+MEF528f8QGJA85QcEHN2TKqkpZ3cEa
	 V/0UK/GXT6UeElF9zT+Q/m4myZlcM9siX2EcelD4zHOcEMYtq7C1iZOYXedESnRIEns3M
	 nw/GdmOQocfHNKYfjgbTSFPqEK9pqqeHcBSFNkT/UG6RCGbP19gdcmF0kelc+FJnikQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PI9ENDsb;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5877E606A322;
	Fri,  4 Dec 2026 16:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5877E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PI9ENDsb
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYeBU2350431;
	Fri, 4 Dec 2026 16:37:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=CEC/5APnPJwOEcuXx
	3hJqx6HDjVtihgyL6dAn5NduwM=; b=PI9ENDsbD2ycL4HqM8H2AIkZuOLJBVslB
	psn6rM/U98+JfbeI0zg0V5VtHXti7vAvwSmz45rzXu/zdQWd8L55eWLBAtBlfADv
	a6jXFdh0HWO/AeIZxwalyL0WxRp31fTmBdUs/Q8PmFDy+319XC3ZeeVL1fKMT0BJ
	znjEDxCdZpye3LMOksd0zfUj8daZ0SRIya/2aPt8t1GKzwZvONK+ZKFdKDxS3V3H
	tc6gqevEDHxHibmtCD4fZExpQy8dhs3Uh7q1tt7shTQevzXwwuzzvAwAfubaPbvF
	CAS6SyxyNdG2f3cB4ixRO002PtnDJg06qT8/i11GiOXTXN6J/TMRQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghjqc6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:52 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYNjg3352516;
	Fri, 4 Dec 2026 16:37:52 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jbnggjs8t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:52 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4GbpjG28377622
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:37:51 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 095925805C;
	Fri,  4 Dec 2026 16:37:51 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A79C65805D;
	Fri,  4 Dec 2026 16:37:48 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:37:48 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v1 5/5] KVM: s390: Fix dat_split_crste()
Date: Fri,  4 Dec 2026 17:37:35 +0100
Message-ID: <20261204163735.237528-6-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204163735.237528-1-imbrenda@linux.ibm.com>
References: <20261204163735.237528-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: Y3FjjAvTO1-FyOl3QnfD1NvSj4fmGx4b
X-Proofpoint-GUID: Y3FjjAvTO1-FyOl3QnfD1NvSj4fmGx4b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX88VM2lwri2hN
 kvQa52rBK2lu/o41E6JcNiye2BsmTQ6ON8kdUzNkungU3VYkRQyQzvuGn6nrUST0y7/xouYD961
 e7tm2lu5LEeXqwZfDUtaQEkP2HwibeD5XFyO6ciqhrA1PhqiUoqef4bwlL9D7FI/X4Y3/fFMfkS
 2w2FuHlcH0Ekm4PiJu+s7MjQHcwCQbESBw08NOCli6jQL2SlQ9MZa6K8x916hShRgf9GHlFW9KW
 F+BfPzf31WKVb5b3U3pdPXLf1syEen+rcOFyWcTsuSU85OTdk3D0c27CX3zT83+DVZp1aQD67cA
 yXd5i38UTA7MuyKttV94rQRascgyTKhC/02qQiBDwoWCGrIWySDxOeHJY562jo6+Y+3QLrcusPV
 2Tmk17OBhjlcWkY7sRrqL5UFrfiDIyhTXPPIMUjFTq3RNZDtDUFGFks7VyM/+QZZiuHi4vw+IvW
 6ls9UOqwuI0LUXvQ4hw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX7EN4VtdjAYl+
 jKLi4J3eUqJn+anAMQ5y8/pKlwvBckCtEqSrkACUKAjzGi1lsyaVEHLB1B6k6I/bHJ/Y6jR6NLT
 roWiDhNhLjDiSnRClUo9DJJ64Sjre8s=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b12ec60 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=vrwSpWrq_QCKnBXoLO4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040066

A large region-3 entry (pud) might have stray bits where the segment
index is located, which is not a problem by itself, since hardware
ignores them.

The problem arises in dat_split_crste(), which assumes that there are
no stray bits. The stray bits were not cleared and could have ended up
overlapping the actual segment index of the split table.

Fix by clearing the segment index.

Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index aee22867309c..02bc874d004f 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -302,6 +302,7 @@ static int dat_split_crste(struct kvm_s390_mmu_cache *mc, union crste *crstep,
 		init = old;
 		init.h.tt--;
 		if (old.h.fc) {
+			init.val &= ~_SEGMENT_INDEX;
 			for (i = 0; i < _CRST_ENTRIES; i++)
 				table->crstes[i].val = init.val | i * HPAGE_SIZE;
 		} else {
-- 
2.56.1

