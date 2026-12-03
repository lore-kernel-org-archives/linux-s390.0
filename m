Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314539;
	b=urHAnndE/UXWYOAUknvmKZRFDH6gMBBdu40XWbkEEBS2vApq/DS0+6EvU+O9EvJf2Y+L
	 hBxumt4AAfQ43pzbC3V4dnNWsK0ksFzMjtxBleNrwPRmBiSQ6jdyHosfDKrkW4fh42YXq
	 QB7EAZOmNj9TG5HS9M0wBth2h5g918agR+Dxf5pfSBdf/TljDNJNqlEer9x+1dcnZ8V8v
	 BeVhWc4DO1IQ7KW/WzIG7UYAPX3t+pmBSW95b1RLJxMMHedjc+07sIa6Kninf9N9l4NL1
	 khE0wCSLOlCs2oFSuPqRbvxEGFl1LMfb92xhu8+mTGW3oXEVFpr0XDREu7kLGc0DfaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c4v3JnNeBONSDcpYzf90FgoN7NQ43OTJYdlMzmZyt+U=;
	b=kEzXbMpWme6/w3UDPpRE3qlvzeVTaotS9IedPCDWWkQsP74K0V/uwLlKcHTykn8z0rTG
	 rDBARHM/3bOr6g+wulMwgC11ghKbPDc1vOEhSL9fM83M1wYgXiWLWMWOZ5eZcDaXdzmhH
	 qvWePMHERIViDiYOu4aevHPGTh9zikaNt8T95Ww710EOs595/K0sKHGttJxy8SyRFbHP3
	 z9mTL5cW7X5DTSV7ymrUdG+NSUVzSoFlSWGgaWFDr1XCrTrl8x0dfXJSbJ9gK+JS9QDuG
	 ExzW1V3hBh7W9h9ERlxNhOle266Oy3Dw6f5ZHaXtSH/+gjhEnztkN702T5IjdudUnfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HW7Lo9uG;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCB6606A685;
	Thu,  3 Dec 2026 16:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FCB6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HW7Lo9uG
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4eJn3815970;
	Thu, 3 Dec 2026 16:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=c4v3JnNeBONSDcpYz
	f90FgoN7NQ43OTJYdlMzmZyt+U=; b=HW7Lo9uGUJ0aqobTfeboM3WLMlg59a0Vy
	CdoEXr0YJF6ythz4i1uiaRoQliee/Hp+r++i4mklS9iIv5rB+Xv1pm4te2+CdA0T
	lZToIAWTvTf1SvODDNUmyH2YO8tDPIQSR0BrLGiydR7g8L9pbTcTliXl26OHxi0I
	r1gee5JtLJNi2ybSqEHm0UbgilQuyRXS7PGEQmteFZXCvJWBdD790NibEZ/kDsFN
	uzYfG9hn6DWBtzqsPZ861Y0B4fszMLufeDI7qrKmWWcdGejv2NGdGDtKuRC8y1zw
	5W2qQ3CyuV0C36ZshI/0zRPNZy/+3HwuhA5Zsr4+G33FZM8B21YQg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7uwt0x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp3RZ2150839;
	Thu, 3 Dec 2026 16:15:33 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa20d0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFSFb39911842
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:28 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0CFB02004D;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DFE8C2004B;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 04/12] KVM: s390: Fix dat_entry_walk() with DAT_WALK_CONTINUE
Date: Thu,  3 Dec 2026 17:15:19 +0100
Message-ID: <20261203161527.188235-5-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203161527.188235-1-imbrenda@linux.ibm.com>
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b1195a5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=ZB-jMgGvMHF0BiKFYkIA:9
X-Proofpoint-GUID: uXEA7ezysx6RnudeSIPLfy4kbaAt9WSS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX2cLA1li40RiG
 /oSZ329TLxxfAXlpnfb5IfzNpwAupYefCO265Jtm1JeExEt4YDgpSe/Xh3E1iNh9TDmQ3nHjJzS
 PeL8v1DUrUYf1Cdbp7aGRRgjQlDFj8M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX7Eoe4D9yQQTQ
 7/+GlgRupI9C4sIvw4tpDyO2310qbVLb2Z6toqivjrajm2WMe1n5sikMUSnboC4pMaSbszAa0h6
 Gi1AsrNdMMWG/iacafzN9iz7EH1kSYNA6t3eU9GTN5IWKViCrYUTqqfTbQOmEtxjrZJzvt1Zf3e
 +Azu1G3/CqLvReOECn/1eTpgmWqv4ildWw6ysM1vsw2+5TUTZ0F3SDMpiNYMUyWyTxtQA7uNqjl
 qZy6hRwkzNFKPrzYVmX78Uo4afJYva9elJRPRgGpSJkDZV+oNdsWrQUn3hdUA16mMSTAdAmrwcX
 HDqswOFxJSdeREHBmLBi530mNl4LBukte+u2vxJByfUXasEX+t5aaJJappjdTXRgjTKImgxq1pJ
 ljHxHdauywG0JdGwuMdUBTyElTEE/ZrXtENQ8za1Qv66xcXYK10T7yT///3OhHcG13+/6taLf4u
 YyNQQXE0VN9N5UdUCKw==
X-Proofpoint-ORIG-GUID: uXEA7ezysx6RnudeSIPLfy4kbaAt9WSS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

When dat_entry_walk() is called specifying the DAT_WALK_CONTINUE flag,
the page table walk continues past the specified level, towards ptes.

If TABLE_TYPE_REGION3 (pud) was specified together with
DAT_WALK_CONTINUE, but the segment table entry (pmd) is invalid or a
large entry, the current code will return a failure, instead of the pmd.

Fix by overriding walk_level with TABLE_TYPE_SEGMENT instead of
TABLE_TYPE_PAGE_TABLE. The code handling segment table entries (pmd)
will correctly handle the situation and continue to ptes if needed.

Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index 7a25e41a1423..aee22867309c 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -425,7 +425,7 @@ int dat_entry_walk(struct kvm_s390_mmu_cache *mc, gfn_t gfn, union asce asce, in
 			return entry.tok.type == _DAT_TOKEN_PIC ? entry.tok.par : -EFAULT;
 		if (walk_level == TABLE_TYPE_REGION3 &&
 		    continue_anyway && !entry.pud.h.fc && !entry.h.i) {
-			walk_level = TABLE_TYPE_PAGE_TABLE;
+			walk_level = TABLE_TYPE_SEGMENT;
 			allocate = false;
 		}
 		if (walk_level == TABLE_TYPE_REGION3 || ((leaf || any) && entry.pud.h.fc))
-- 
2.56.1

