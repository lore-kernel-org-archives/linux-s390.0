Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644759;
	b=OJn2Cp0ZWUmMaqNINXxo3+Ue5FfTFxW/6CVzc5WtqPuhlKHU33X1K44CsMGb2cjAFb09
	 qOzAH6OkoI3cfRQfFCewvQTQb+a38Y8SvvmovCobn1vfOfFaSfGFGHIeA8USbtIXixrqb
	 266rEYzNFgLtU8EA3PWTHN1AWNtHdTRhjaUQpBKuYYdxilIsUsxE4RWlHkyjByeY8me6x
	 Lct5Aqw5t8e+RGP8awX/7CB7rzazFP/QjQuTtL7dCbj6vb4Ld3MZ9rbiqhgSY08cT6p11
	 LeDTlj0Wr2UX/owk1I3HQWNjsTE5fP+lbkei25vAUoDz5dbd+B/qrP+RIbIiq5CsxjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VwQte0I8tspYnH+BAnIfIBWTIQEBnG9OI0tDpgO3vgM=;
	b=en3LyX07HOLGPj12/0nCcEbCqy6+DEqSc2Fhbph9/Iu4h7qdaQXlXHeM6vPDdp7XgVL5
	 6M4cqt12Is3PAuTujKoGL4bvebgowV3wLBJUhkJRIb5TWPDJ8MAr0nixMMGLO9Y2q+7Xk
	 z9yMnxCurh/dcYg12hiC6RUXraByclbiU8NiKDphRxYlOjxpzgyZ5Po8L1fY49PPVW3MX
	 8ZAsB7WFLyrraqOMCNtXGWlj0aa7Kh0KxDkCEJRFDimXkHj1IWOmSRiKxxaQ+9zRJQwUu
	 fVrP1KFsmADekB+9zlVNrKd4Xb0pwW5eKZFH181WDIOQFQKrNJ+9WIknIQ+/SZbFxVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QUVUv5oP;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E65606BB43;
	Mon,  7 Dec 2026 11:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E65606BB43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QUVUv5oP
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AULcQ1898668;
	Mon, 7 Dec 2026 11:59:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=VwQte0I8tspYnH+BAnIfIBWTIQEBnG9OI0tDpgO3v
	gM=; b=QUVUv5oPMXxzCp5+CoKrCRbLcl2P5qEwRNZFYzbBPajQqGESad5Fft54U
	8PEY2JwoxKdwgIWGwB8c+Mw/UeBvKvbYJhGxb2mpDZrcAIhhGUuDhDE+mtkgX0Ia
	mdMlbbgBfImkMPgXqjRZvrv1Yw+6IsauDz68PDg1ONGYmvNghNSC5OnJ+rC7Q+Es
	9Fi+IcEvyChlhgNDdzWJr9pba9UL/+4o1a0AC7tyg2IeXgckqPULL+TG2sl2eej+
	zAb/H0KQeO5xIV+tpPDpeH1yNqgE30pdDexn1lSI3xfmE08JDkUGbfPUjCWbAClX
	2+7qZehitS/uu6E9YEW45+RrIsrFA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c8j0k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:59:15 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYHEW3471717;
	Mon, 7 Dec 2026 11:59:15 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh4urk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:59:15 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7BxD1E34734802
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:59:14 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A99E58064;
	Mon,  7 Dec 2026 11:59:13 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ECBEE58056;
	Mon,  7 Dec 2026 11:59:11 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 11:59:11 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v2 0/5] KVM: s390: Even more fixes for 7.4
Date: Mon,  7 Dec 2026 12:59:06 +0100
Message-ID: <20261207115911.155224-1-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b169f93 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=JTI5xbsdW9kMggr2m6YA:9
X-Proofpoint-ORIG-GUID: q3FPt6EyKgdfiDgFwB3LUH0Jacu6yO5x
X-Proofpoint-GUID: q3FPt6EyKgdfiDgFwB3LUH0Jacu6yO5x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXyFYRxmDJjsMv
 fFy1eq2xRm0AK/UU6iVkZmqdHVkeQ/4vSJBIlXUdcZ7Evgfm3ISVBVdtCs8T6Di1yp5nB7sHt+L
 kAe76kUIc6PTY6bugAFsqA5wV2A0PCQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX2E77dK2oeCgj
 ys714tct0fdH0xUclu5mYdRbDRjfVHf/fvseSQyIsv3uH17nMY5wb/HfM7FlSZg6auAWws+UJ/O
 j4VVx+2q4DfN4WWvqhddqVh00e9ePYXo7OQbDnrCqH1a8NXdGUIeRn/ayGMcRm4MBSZeleroI7G
 4q4RQWxl9uFw9LEsKLh9I+WkcBzdhyP9zKTZG5eNylujtaCkBGmJkb9urGAbUCQr9yGiGhCalqw
 w9Ct5+UlEMxV7YdIgggsNOLXvGHc67vK7YKs/xb6MRM6oIFgAsDtS7f5drnGga4ZxNUXddOyQyv
 9+YaDgFBEOj/ogM4iqwGosmUKHCOfd0EMFJyPhiQDN+Z5m/GKo66cXqRQ8bXp049T3i23WtzmLl
 ahqlSRaljmIX2LgP3Vq4lJAzwNSsH7Hmd7RkDwhj1SQ3cO9hoSYNIPe8ENehogyld5iFIgW0Vr5
 dE9kTCyKozQxC/aY1Vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035

Builds on top of my previous series "KVM: s390: More fixes"

When the guest is using CMMA, only allocate the pte tables, do not
fault-in the memory at the first fault in the segment (1M block).
This fix was postponed from the previous series because it was not
ready.

Fix a few other small but important issues, including some races and
stray bits in page tables that were not ignored as they should have.


I am afraid this might not even be the last series of fixes for 7.4.


v1->v2:
* Perform top-up of the mmu cache before attempting to allocate the
  page table for a cmm first fault
* Explicitly compare the table type with TABLE_TYPE_REGION3
* Minor improvements in patch descriptions.


Claudio Imbrenda (5):
  KVM: s390: Only allocate page table when cmma is enabled
  KVM: s390: Fix race in handle_essa()
  KVM: s390: Fix race in _do_shadow_crste()
  KVM: s390: Fix _crste_fc1()
  KVM: s390: Fix dat_split_crste()

 arch/s390/kvm/gmap/dat.c     |  1 +
 arch/s390/kvm/gmap/dat.h     |  5 ++++-
 arch/s390/kvm/gmap/faultin.c | 24 ++++++++++++++++++++++--
 arch/s390/kvm/s390/gaccess.c |  2 ++
 arch/s390/kvm/s390/priv.c    | 34 ++++++++++++++++++----------------
 arch/s390/kvm/s390/s390.c    |  1 +
 6 files changed, 48 insertions(+), 19 deletions(-)

-- 
2.56.1

