Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237449;
	b=0PDbDyELYDDas8scznQYirOVXEJyXBLh0ME+zZ2P9H3QoQ/vk9FiIITiJ8CuBd+u3daa
	 HxJAuv2927ilL+VkCgWhb0LKt8+4kSMeRg+H7L848PvSvrAOpYgz/jV4j4Kj+/SgAB433
	 4Zvmsu3FiSrFlUC/6JU38ltlFpQolBMla3fdCyUyawGzkuCxEi9C+e1xvFlA2hxbBS/4V
	 B2oY/ZSipPVkKoLALQ4R8NtVxtyytn9LR589f+r/0F2kf6onfWT6ZVTixFyJ8oBPEXgso
	 D3hWFE4gAdbrOFn2IxTVfzchBAoayT+wtsFbgODwcz/PLzBOsrOA9Ijy/ofNZw7V/AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jwhq6D6qAkz5J+6yy/DadVaLomImqc/K8XgzJgOzxAc=;
	b=nV+lfCNVVFxNK+RslJMXbT7vQqJ/RWkGvNCTDDa0tzdCM5DzbEuL0MYFjWnMOqTKRc/o
	 dzXa6axVqxLDoyelZshHpUyOvDNvkcIvuNS8p8/CAjAhFCydfX/L6/9riukmwOHkxQ8Km
	 086WfgYKQ3fdyK7yPOuyzjD1y8sCJpYVrYpIhi3Yro1+02IkxMz5yQX0OhuZ+mjOVBR/h
	 l8IKxivIWQTXg+SJOzvU/KJWaPPmKyWdH61VBBWLSb1rWZoQz6DQeZ3/65Uug9uhXUFrt
	 hKz3/ewCIqrvXV2VLd+Cnph/Q/ENv6LBc0XGHcvXFa1CgIFJM18NYJoVMqJRgDlfObg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=neXBXRHq;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3D3606A33E;
	Wed,  2 Dec 2026 18:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3D3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=neXBXRHq
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I55dD1191087;
	Wed, 2 Dec 2026 18:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Jwhq6D6qAkz5J+6yy
	/DadVaLomImqc/K8XgzJgOzxAc=; b=neXBXRHqYkAyUXwcbqois7Sqe3KMnEczd
	cRkcYCloh4yN1qrmvqil183M5/R48+TCOhZA0eNhXhrBnfozvUKdJwHHpJuWcT0l
	jhFqmYVLFmI+1SmG05tJvfnfpx83k38xL8rer8/BMKpW2R+OuK7yuHnzCadP4poe
	2MyOT+zIkWkAZKn/dK7Ebm/c/HqM6XmWRjJQ7atDM+t32uXXFw/6cCaw1nVJvod8
	WuKdYZaMZKJqqcjn6pocZqt1zmopS9NawpYsrRyZXmnLiWVOqV4DZo5bC/dJUFo5
	kaI5/+5Os+Obmt7wuZYrToXcdg/T8rJ045C+RiThARc1XifRcZi6Q==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkub78x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:26 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7QC82796968;
	Wed, 2 Dec 2026 18:50:26 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsb3e1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:26 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoMFb27918800
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:22 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 066D020043;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DA2E92004E;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 05/12] KVM: s390: Fix soft-dirty handling in _gmap_link()
Date: Wed,  2 Dec 2026 19:50:13 +0100
Message-ID: <20261202185020.241132-6-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202185020.241132-1-imbrenda@linux.ibm.com>
References: <20261202185020.241132-1-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b106872 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=o6lQO03veSDV3w01_vIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfXzLBq3W+wJ6ob
 L9CvnkAtXl5ZNvsJgRMDN86X2APzeof1M6PkIgcGWn8VWmqQesYS8dYoSa6sGoWX+kVs07bNHyl
 0TVRyZy0TYFEjSphlS0D15rCbepUDlT4qHcZ5DpUG9ROnWDofFKAbbqQjLfaE5iAmoD8cpfZ+tY
 3Zp/qrpeYgNKoq+pnxbsIcMbSEGJsUnQCjO1ROk59M2G1CkOS+hu4cH7393CNrfQPDUo0LV2+Nb
 OpHSnZIzo9Sttq0YwkrhcZH4P0QvLu9cQcmLIOphitULfn3kPQyPY+bCXd62G+Ddns2FKlv/9Zo
 AOQ8fzU5hE+PI2MmcRINWwH9c/YIQ6eUsjssalLAGDfq8ktoZqeQv8RCxpIW9lGPmw6i3aammzJ
 oSKNKqOIIy3ybVIpihFFdK5paMIOwT9c+g7AhM2+OQiJQAr7acHGH6PFaQpKjXulwi0xGW2Od5z
 /cyt1Z+d4Lyprm7ii2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX9z9NIZbdcB40
 2QjamWpqkNkQAW8BViFeKj0Zrly+OxLqyosi8KaKibdGEKoiaDwlT/sg2nvW6OAQ076FTaYk261
 gMEetMTVwli1DXa0TnWdi4HlU1Uehdo=
X-Proofpoint-ORIG-GUID: GiOLGoZuDMKZbOlWwRsNgnB3WWO6fzqt
X-Proofpoint-GUID: GiOLGoZuDMKZbOlWwRsNgnB3WWO6fzqt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020074

When resolving a fault in the slow path, via _gmap_link(), the
soft-dirty bit of the old entry is used for the new entry, overwriting
whatever value it had.

If the new entry would have set the soft-dirty bit, it is overwritten
with the old value, potentially losing the soft-dirty status.

Fix by ORing the soft-dirty bit in the new entries with the old one. This
way a soft-dirty entry stays soft-dirty, but a previously clean page
can become soft-dirty.

Also fix improper check of the old crste. Use crste_none() instead of
the improper open coded comparison to _CRSTE_EMPTY(oldval.h.tt).

Fixes: 94fd9b16cc67 ("KVM: s390: KVM page table management functions: lifecycle management")
Fixes: 45921d0212d4 ("KVM: s390: Fix gmap_link()")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Janosch Frank <frankja@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index ef1243ad4e54..790f44a4c803 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -825,7 +825,7 @@ static int _gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, int leve
 		pgste = pgste_get_lock(f->ptep);
 		oldpte = *f->ptep;
 		newpte = _pte(f->pfn, f->writable, f->write_attempt | oldpte.s.d, !f->page);
-		newpte.s.sd = oldpte.s.sd;
+		newpte.s.sd |= oldpte.s.sd;
 		oldpte.s.sd = 0;
 		if (oldpte.val == _PTE_EMPTY.val || oldpte.h.pfra == f->pfn) {
 			pgste = gmap_ptep_xchg(gmap, f->ptep, newpte, pgste, f->gfn);
@@ -841,8 +841,8 @@ static int _gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, int leve
 			newval = _crste_fc1(f->pfn, oldval.h.tt, f->writable,
 					    f->write_attempt | oldval.s.fc1.d);
 			newval.s.fc1.s = !f->page;
-			newval.s.fc1.sd = oldval.s.fc1.sd;
-			if (oldval.val != _CRSTE_EMPTY(oldval.h.tt).val &&
+			newval.s.fc1.sd |= oldval.s.fc1.sd;
+			if (!crste_none(oldval) &&
 			    crste_origin_large(oldval) != crste_origin_large(newval))
 				return -EAGAIN;
 			f->crste_region3 = is_pud(newval);
-- 
2.56.1

