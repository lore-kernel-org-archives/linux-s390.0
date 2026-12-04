Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402276;
	b=OAaIZHQtyglYo10k41vsI0weyge+pJlgyR3eYIh4ecE0fz+g8s4QDHZGW2vjSSwlCHjw
	 SmJlZOrVDb+ijNAbDEFFnqyconCqqICNRUCTZPgv1MAU25/qBKjWchd4EB8MuRBtlvsbD
	 gqQr/tQcBK7myDBw1Uif4MNfxrETSH5Ph1x8Ci9ebO4LjVz6T3CJNGec+n+Z5TT2A51sO
	 8GOVHaOZId9vZRemR8xQZyr8rm4CmZWDpQgzhTtGZw7NwhYAundfafJHQE9mjS71OkKSd
	 qMGd7tvKBG7EStV3J91jlQ92Ys+t28pQjBYRiqn+WH7OXMHwVH1UnwnX383T2u7cgZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4an4tsO3NR/HzQ1LYpWNTruuxpTZ9RUs/Mi8zho0hq0=;
	b=GF1RmPk/yklxiywTH6AhMRLR6Wb+5PL7zHGomHylbL4OLQ6uccOg61CLLZnL1OYJyPBS
	 HMWSkqdif76HfJ/jywxBcijHg43uk3LFLJXbEoFKXibSNV64aXlsDZaSjAUiDFx6zLRZQ
	 y+6onViT5vAPamJTBLQbWSj+3/cyku8RezqR50lDXPLKbCYhBfTZMvzLZxYsOaA1VHUKp
	 vrPtzoCtUZgEL3z3s/LD+d0p2+g47kKISYnCmtTVdUKVLWZMoGXZEEsKgpCSLaYjvf2D1
	 WbmKQfn3/EGuegTUMC5VsqFHjSKsEi+45J1h7SVTqOTT4PphHpJh3bpTNrJvpVy4X+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g20gNeDM;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F46C606A32C;
	Fri,  4 Dec 2026 16:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F46C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g20gNeDM
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYZha2350293;
	Fri, 4 Dec 2026 16:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=4an4tsO3NR/HzQ1LY
	pWNTruuxpTZ9RUs/Mi8zho0hq0=; b=g20gNeDMoCPKvBk9cx/CqDH+VU3San4eK
	IqEoMehLCQnr2PbiF7L3xalWpTTPbg4TRuElFIjUGcYDDKsYIIWGMDoSFlDiw9TD
	nOd8SCBjCABXfL02xhqmQl3s9u9mriBYWRAxXVwKvIBN9SKUbtmy1IzmLUx7lbc2
	vpyzaZyms0/1V7dkg4q131dr9fWQTYPWhjijfoJ2WKFnnQMe2tTd7iCmzDaZmoMF
	ChQk1hrvXAtDdOF4OTPOa/9b0wt0TEzYN9/sj9k90rhCdLu0E/1FjutZJTkhWg7e
	3GvZTgsV+ixZSNJS7LPs4iNUrRiWzga5m6pPpB7oDNfAx8PLfUe0w==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghjqbk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:48 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYJXV1125056;
	Fri, 4 Dec 2026 16:37:47 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9u9ef-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:47 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4GbjMM27591188
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:37:46 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AF6535805D;
	Fri,  4 Dec 2026 16:37:45 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A21DD58068;
	Fri,  4 Dec 2026 16:37:43 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:37:43 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v1 3/5] KVM: s390: Fix race in _do_shadow_crste()
Date: Fri,  4 Dec 2026 17:37:33 +0100
Message-ID: <20261204163735.237528-4-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: -BFf0IRZ6BqRBHMpuCqLYM-ByL7EAGDp
X-Proofpoint-GUID: -BFf0IRZ6BqRBHMpuCqLYM-ByL7EAGDp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX/WdCiqm4iZEs
 PKX+Qv39A8+VXUOloZEi24ggTLNQWWIHVRJCnddtMAcSNUZVjLC+zZefbjpk52LtUSIBbGSvO8P
 NFaNmY0ndFL4E0Z3QlA/TwkNDYpaeXl8aDSycKHD92Iu7TqLM16Z1YHr1c7spbymyJvJ4XQORyN
 cuD+q82crzKxzsAO1+AXga51FgKPtPM6OY3Lj/fjAL/KQCztXrhuFmnMQhEt2W9ckXnbd2HJo6u
 OgDExCNBhNMWNLmKghRG34Ek8l5xZJx1Tsoedfi6QiU+xl9GQCWt6jqvAAULeDvTnKEv3dhB9MD
 jxQNtBszrLQROJbt9JxR1H9KPKYqNmgECasOdqOekFN5vpMlxteWBbym2ESrlRcgTd98KwmZfQo
 G9zi+dLXiJKe0ypvNjRUAViFkIx0/mAqoRTS2dmEY/BOHTsCZ90J8Wavfo09AICSRRystXPDqsm
 nmcUN7+P4bNGggfahVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX/72wPB+8Bq0I
 JprVQze2GBe+Fe3TvcvikhcPdtf6DcpsZu7ijrGdVnXDtnwGHEdSw+01QIs914rr1T0d9npsCSV
 DhrOhiTOD4C7N3fjSB1gV0IZ8HMA3xQ=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b12ec5c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=s9Kynd8IFcQ5sGu6SdYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040066

The compare-and-swap loop in _do_shadow_crste() does not check whether
the large page being shadowed is still large. This can lead to a stale
entry being installed in the host gmap.

Fix by checking if the entry is large, return -EAGAIN otherwise.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/gaccess.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/s390/kvm/s390/gaccess.c b/arch/s390/kvm/s390/gaccess.c
index 158af3415e2d..505390a80786 100644
--- a/arch/s390/kvm/s390/gaccess.c
+++ b/arch/s390/kvm/s390/gaccess.c
@@ -1481,6 +1481,8 @@ static int _do_shadow_crste(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gpa_
 		if (sg->invalidated)
 			return -EAGAIN;
 		oldcrste = READ_ONCE(*host);
+		if (!crste_leaf(oldcrste))
+			return -EAGAIN;
 		newcrste = _crste_fc1(f->pfn, oldcrste.h.tt, f->writable, !p);
 		newcrste.s.fc1.d |= oldcrste.s.fc1.d;
 		newcrste.s.fc1.sd |= oldcrste.s.fc1.sd;
-- 
2.56.1

