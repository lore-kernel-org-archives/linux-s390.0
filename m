Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014401;
	b=HQMEQp+1v9g7hrNAe2Pv9XdQE08O7NSxqNc5O/mqSgT1yORs35Q5o3QtWFMHOTp5CJkT
	 oOLB7QeHk6aduu+4zTUSgryjRF7PR6dLjq1XbKUcz86gUlsXmhxbul7TWWEyqm6pDZV03
	 aIwFY5zlL00DyFgzpcDU9U3gsh4XeR5B8zB3/Nv1tJDYNEw64BPwekHsQN0RMd2GVxVNk
	 zOTuQqONQ91zT52SnhfF+siee9CrLHfySxBKkoFFvcgHMt0f9c6I7RmWljFNrHv6F/6WZ
	 Xa4AzeYVwwgcvEnsvtyYEhr/xnLVSESRNVZt5Dg/vcyZlhn5kha4a9Nd3iOLidyOz8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+mKPeBhn4ymfdqxRl5C41SNTeF6AooMOcWxRW6QW/H8=;
	b=eE7flAOfwAMv3v83qtr9vBZVJD1zootJdEqnKpOUAPq4ZI71csgwJkU1EeImERDwnsej
	 JD+/sJwz1vtGodrsE03BDHbfnvw2nxBXGxss0UW1a5CUf5psGYRU8aKfa1V57OG47gusk
	 LctBGFRW7vE/LhVEJveTORpt1KhX9CqElivM/IK2kQN8OfKcYdFKTmQRTzlYviQbW72T3
	 xGo4mR2Gyw4PmqsKXsPU2MWx98cnU1F8orpaTXRdgj+h+8ZV9uQ/v8j5ycmxg3HvqkXx7
	 SAB/vm79MTchu0QSa1yujhrMOGy5GSZ4Usc3aDZRAcpcQQTXEoKdos1B1+d0lGyHMKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RKJW5Did;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C89606A680;
	Fri, 11 Dec 2026 18:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C89606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RKJW5Did
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0D8w243586;
	Fri, 11 Dec 2026 18:40:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=+mKPeBhn4ymfdqxRl
	5C41SNTeF6AooMOcWxRW6QW/H8=; b=RKJW5DidAwBeNockyWCEZYPPbv1Rd5XvX
	mMWa3bwXm/cBM6+oLUYEHkxrwoo5Tml6pY61Sm3fA8pJnD2LpY4poQYVuaT4+JnV
	avLkRioY9Oc3pL0CXKjkJzjlpO4W9IrwFa6WK/wR0SXN3eUiY7u6fxRKokH9v2O3
	6v122dpc3RhsoSgpRnBHH4gQLfUs+WBDFtXYwrLMB1MA+c/NAHjPEWRFaC6iS8Vx
	Dr0wuTEhjXDzzOcvnHdsA+tG7MWbHWk7EzWN5QmK3KRfMTJRcz/twiJXD65iDdwr
	k4eRuHaxUL8cussqh+aEKKV0j9C0xJFnlbLOXGjnd4+msLlYSd5bw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r8myr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:00 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4PYI2232770;
	Fri, 11 Dec 2026 18:39:59 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj6sxj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:39:59 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIdwsg22479440
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:39:58 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EF5C058056;
	Fri, 11 Dec 2026 18:39:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2925F58052;
	Fri, 11 Dec 2026 18:39:57 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com.com (unknown [9.61.88.95])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:39:57 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v3 2/7] s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
Date: Fri, 11 Dec 2026 13:39:49 -0500
Message-ID: <20261211183954.526982-3-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211183954.526982-1-jjherne@linux.ibm.com>
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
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
X-Proofpoint-GUID: s2Ni2Rc9WD9_dcuq9xEoQe0Fs29e00eU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX5wVcnOIHoKwn
 LvfSorN4pdc8frsisaqeKvVFZ3PeCS7f6qlgH1mEHe1iorSb5Vd2JN2YDfNHCqZAg9ss09X0xBk
 6XyepLibs8mg/+5AJmb/MqwAPZ06wkQL51uU664cSMxSWdm1u4wXQU9FyLOPW/Hhmb1uyh9UjOU
 OvzGMQI3FZ1ezIveSxgkbjq54Kz5amYHOpeiQLsKler0JoSj7x0fRsapFvkMwggzaQRGqa4HoJf
 2HN240hOXMUeTYIbt1YPfObuec+6ain3tcHUzR0OoB/KCNenqEiWTr7thCtF7eIcRMKoqYV9T8F
 DcsgPbIZJqUJs53a1lKxstWVUfGzD2V+oMPKG7Hz/o7T/Bd1Boectoy+5xHTeZJtdLTeeILy/2j
 TC3gEgpX782vfZsu830uzSAnub9SK4JehZE6mdpdPsx7Yp507e4WIjdblfKlYyIh6Ky1VcPYH4w
 Peyi6tcdUIXoxT/g8Eg==
X-Proofpoint-ORIG-GUID: s2Ni2Rc9WD9_dcuq9xEoQe0Fs29e00eU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfXyopD9H2XVghe
 G5red0D3V9bgDjesgS1F2+g9auTsmhdJgtkORe8Kk9uRsbKSuaHn+rT1Ml5Pc0uhWSNk6uSfT+O
 XtvT9f66DzPEzTsZukk4byl1kD2EBSk=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1c4380 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=_zktLtGPTbP3E2KA:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=9tWGyWiT0-qefquZCL0A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110073

vfio_ap_mdev_set_kvm() pushes matrix_mdev->shadow_apcb to the guest
without recomputing it. The shadow APCB is only updated by
vfio_ap_mdev_filter_matrix(), which runs when the configuration
changes, not when a guest is attached. A queue whose reset was not
confirmed during the previous guest's teardown (reset_status is not
AP_RESPONSE_NORMAL) can therefore remain in shadow_apcb and be handed,
unreset, to the next guest that opens the mdev, breaking guest-to-guest
isolation.

Re-run vfio_ap_mdev_filter_matrix() before updating the guest's APCB so
a queue that is not passable is never made available to the new guest.

Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP resources assigned to mdev")
Fixes: 51dc562af09d ("s390/vfio-ap: allow hot plug/unplug of AP devices when assigned/unassigned")
Cc: stable@vger.kernel.org
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index 10430b9446db..dfb3928d4dc2 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -1832,6 +1832,7 @@ static const struct attribute_group *vfio_ap_mdev_attr_groups[] = {
 static int vfio_ap_mdev_set_kvm(struct ap_matrix_mdev *matrix_mdev,
 				struct file *kvm_file)
 {
+	DECLARE_BITMAP(apm_filtered, AP_DEVICES);
 	struct kvm *kvm;
 
 	if (!kvm_file)
@@ -1850,6 +1851,13 @@ static int vfio_ap_mdev_set_kvm(struct ap_matrix_mdev *matrix_mdev,
 		kvm->arch.crypto.pqap_hook = &matrix_mdev->pqap_hook;
 
 		matrix_mdev->kvm = kvm;
+		/*
+		 * The queue state may have changed since shadow_apcb was last
+		 * computed (e.g., a reset that was not confirmed when the
+		 * previous guest was torn down). Re-filter so a queue that is
+		 * not passable is never handed to this guest.
+		 */
+		vfio_ap_mdev_filter_matrix(matrix_mdev, apm_filtered);
 		vfio_ap_mdev_update_guest_apcb(matrix_mdev);
 		release_update_locks_for_kvm(kvm);
 	}
-- 
2.43.0

