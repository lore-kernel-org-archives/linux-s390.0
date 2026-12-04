Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375500;
	b=KEZkJAD4K9IrbREvXfXQjeeGvM/EAlfM2WXSpAP8KTh1kQdJnzaUYY1dkXEVZjXwtJQ+
	 AUoW98joM/e0NOoj60H7A7ZtO0+Wx4BZg6e8hUm/isCQZpljh45cgAVRSi3bLfIwkmZcN
	 KWmOwZJTzjchOmmAlpc2ufwqwL3gmcTNaoe55Cb++nFXns4MobCPZWDpHDQOU9qB+WvdM
	 lgWCOUhJQHnL8Bk2L/0LaJo9H4tzJWQRbeXm7TXBDzxWHGrOlOE6NTHaXMlfd/oEcr0Kh
	 sPK57WLMkuqcGuzlLJQ90VcZzAtq/wTRAoEK9sXR+9Lmx1pb/ScAM0wTpEHe1ykQtpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2wr4/LMaUUZoX8k9wA3jQJflPQdHPh/kqdpyo3C1uus=;
	b=PR/kyA4Tp+0Z4SXLHaWaJv8YX6U53Oty6a6jV1CiM3SqR2y+Ni3KdgU2hNEa4jSyH0Vi
	 2TtLZK9A5Dqh0tUgxCegQBj4H1F68x3Ow9eyQsJiDfmSEa4DydpA8mqUR5wUVQ02bvrbO
	 I/r+cb4m3vPkH3tEo+QGedzVSamaZUtLVW3sZLjYBQwLIps87cHIGlKqubLTXVLQ41aof
	 D8Fh8r6sFW0bjv7m0CVx/VN8pI35Y/BMUYnMWk0ta5/6M8iiVSfJUCSPDn/OKh0QNz0fr
	 wSD9cenxy5qDnYULJ/7wT1VKzeGaBQIp0OqzMzdU2Uv+nT4kQeIckOPCf28fCGa9AYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tz4UXgrK;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3C7606A32F;
	Fri,  4 Dec 2026 09:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D3C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tz4UXgrK
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ZT2H002579;
	Fri, 4 Dec 2026 09:11:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=2wr4/LMaUUZoX8k9wA3jQJflPQdHPh/kqdpyo3C1u
	us=; b=Tz4UXgrKsxfepdgFdeGsmFVkCbttWe+3Cc9DI/TsCqUDkoh5KhUCG9Gdh
	zwXg6cF8BzEZidc80iAlS4wb9/Q1C9E5Foc6WHdhdjZShFjKeWi7HVlf67q43VP1
	VziCPeYbyBjo56kLQIQfAAFOC4ZlQbaKrpct1ZckObdDMsjpU1xfGhtxT74FFflh
	JLvad6RHjVopo4lh/+coFgFZiNECMcJROB3tQanYikqPfbpLvxqMO3/GUWefSgYN
	K044tcRXY+D729FTH1DKU4OsHVWWsngTBOnZ5sjUU2aThIy7lprFBHbfKDzHI0E6
	ew8KnHRq0CDj3m15wLqa4F4+co3ig==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghrn8q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:11:36 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B46DCmS2745897;
	Fri, 4 Dec 2026 09:11:36 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa52je-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:11:36 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B49BZVv19399298
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 09:11:35 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0EAC35804E;
	Fri,  4 Dec 2026 09:11:35 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 90FA35803F;
	Fri,  4 Dec 2026 09:11:32 +0000 (GMT)
Received: from b35lp69.lnxne.boe (unknown [9.87.84.240])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 09:11:32 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>
Subject: [PATCH 0/2] KVM: s390: fix longstanding s390 debug feature bug
Date: Fri,  4 Dec 2026 10:11:29 +0100
Message-ID: <20261204091131.150681-1-borntraeger@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b1283c9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=n3wwdCGUq5QHCCitNYYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX2+kIhj5Dd6VL
 UKul6eoxQyFTrvTpiwBzHE1ckoRP1hksxK57idk0YYE/Cj14Q24T/zTAmSfHG5K6xJCPDoz01lp
 cZZaReF5rsTxZ3xxoKSwCVUOyW4gK34=
X-Proofpoint-ORIG-GUID: fIGRYnP0xIxE68Ea96ZfUUSZGpnvvyIk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX+usHo2jTWAJk
 LNPci9l8TrK80c6pxfGbDJxT8JOZlwJjdI2ZC86xmRrZ9RUIb5eZkaGa04DBMDLH3qqP95dvxpV
 3UoZHc+OvSOLPqY++X65sFfwAM4LNBhogklhYyhJ7TLktD00aE0Cji/F/zhxdDIkds999sicrIF
 NRdvniccFB0pWZczBRAuhkgC7dCHHhkjQ/GSYjadeYJz1NfbBWmGjqQJv9qOfONlbkqHlFrL7+2
 VJ4tO09B+eQ8Kc7xZSqg2ivDEpxhgW2wqruF0oIPwNV4XjgcTRrFNzEEhbSWxc+PGWlqgCjJJvO
 Dy5Oer6YGQ34w+BS2rqVwleDzxemgZHR+nqXOFoR5KyMRL9j4eUAeId/b94iqcDjOXDnNDB4CyR
 9iGVf7hyrCNjvrSj4cYohOR8uasMtKI9A2GpjCS7TbAE3b0y9zYy7LH/dUJdFvZajhu+PhOs5Y5
 69HCdO2kVgqJvdEzjTg==
X-Proofpoint-GUID: fIGRYnP0xIxE68Ea96ZfUUSZGpnvvyIk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040036

There is a longstanding bug in s390 kvm that was already fixed by
the arm on s390 variant.

If a process creates 2 VMs the s390 debug feature does not work:
	debugfs: 'kvm-<pid>' already exists in 's390dbf'
Fix this for s390 and change the arm64 variant to match the numbering.

Christian Borntraeger (2):
  KVM: s390: Use a unique s390dbf name per VM
  KVM: s390: arm64: Use a sequence number in the s390dbf name

 arch/s390/kvm/arm64/arm.c | 3 ++-
 arch/s390/kvm/s390/s390.c | 6 ++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

-- 
2.53.0

