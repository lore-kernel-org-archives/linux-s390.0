Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085703;
	b=UOVnMJVkkhR2GTg1QEgVpgL5aAcG636iHNOsWEmDxi2cmTnq3IFHCKz8rTo+b08d0NeT
	 jfOFnM6gJoRUXXy6ClLaNv/3MCbUba2PEjKiqNX+SzOxz7gCJZmfihBCw7Bw/LKt4wemF
	 h0dF0QascSftQsL51TLdgz0jhx4LPi4rTu8qSutTFRCIyjUHu5tFThQPYHqLZz3lVS9x7
	 8fygkRSI9QGQ85svJCYCSPFXEoeqgiZ9HRAdsP2WpdTLi5XBNrdz8Pf8AJuEBm30fIRJR
	 pJaP6RQv5kKViYOp7GiqCc5s3DZLOJmVchG25G9I2Lsr2tSN+mEDwYcVuFBVIP1v2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0UmkSJnS4DshFEpWmTsZmuHyH6oct1zAqnE/nR1LZaw=;
	b=tSklMzP87UGQHZgcr2A3hs0Y2Q6FuEkJBEk+rUrXvewmLAEns6WI8Dox7GQ5mCf3lBNU
	 4jPiO4dkRjDJcjVOTd7RKTw4XiCBklT3Y6YxpHudQk5YlvTBHK50WfytUMutpldQenqfN
	 T4qbjj0TAbEfW0IBNwkQMfB/2Mkt+acfw32c9quXHdsfemkWU//WhV7ZuhXvhxVTlMSJY
	 DM1Bmg/MmF8+ful7CI+MUg3/NRMTXdYYpZjWBPjz0KzBC0ULoNwR1GIRarX+c8Erwfpyp
	 OykmsBovTpyP3Ck2IGZPy2s+DEhuy6yLpRCE2KXAmhCBP6lvzKnr075MWy2ercCPgCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=inH0ffO7;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84118606A334;
	Thu, 24 Dec 2026 04:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84118606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=inH0ffO7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0U
	mkSJnS4DshFEpWmTsZmuHyH6oct1zAqnE/nR1LZaw=; b=inH0ffO7ePB5R0PZmJ
	7ptB3ivvxV8nphS/opF6CjHS5F6ArWbT3yQjQ4WfesyehcdRUMh+QBo8MTXbUo8K
	So9WepZLop86YpkptmRkkCuGeaC5TupiKvjzvpdWXNWOP4FXS+xZbmgdVkk55Q14
	EjJ96I/EChP0Lly303LctAaxo=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnb8smnCxrSsUMQA--.18476S4;
	Thu, 24 Dec 2026 12:14:37 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: vneethv@linux.ibm.com,
	oberpar@linux.ibm.com,
	hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	schwidefsky@de.ibm.com,
	cornelia.huck@de.ibm.com
Cc: linux-s390@vger.kernel.org,
	akpm@linux-foundation.org,
	Ma Ke <make_ruc2021@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] s390/cio: Fix device reference leak in chsc_async()
Date: Thu, 24 Dec 2026 12:14:27 +0800
Message-ID: <20261224041428.2821306-1-make_ruc2021@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnb8smnCxrSsUMQA--.18476S4
X-Coremail-Antispam: 1Uf129KBjvdXoWrKFy5tw4xJw4UKF45KFyxGrg_yoWkWwc_ua
	409rnxtr4DCrZFk3y0yr47Xr13KF1Dua4rtrsxt343X3yUZryfXr4vgr93Ary7G3yDuF9r
	XFyUX3yFgr18ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRM8nYUUUUUU==
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC0w4YI2ssnC50twAA3Q

chsc_get_next_subchannel() calls driver_find_device(), which takes a
reference on the matched subchannel device. In chsc_async(), when a
subchannel already has an outstanding request (private->request is
set), the loop unlinks the spinlock and continues without dropping
that reference, leaking the device reference on every busy subchannel.

Drop the reference with put_device() before continuing, matching the
normal loop path.

Found by code review.

Fixes: 9d92a7e1b0d0 ("[S390] cio: Add chsc subchannel driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 drivers/s390/cio/chsc_sch.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/s390/cio/chsc_sch.c b/drivers/s390/cio/chsc_sch.c
index 225aaac7dd30..4d3cdec8a735 100644
--- a/drivers/s390/cio/chsc_sch.c
+++ b/drivers/s390/cio/chsc_sch.c
@@ -215,6 +215,7 @@ static int chsc_async(struct chsc_async_area *chsc_area,
 		private = dev_get_drvdata(&sch->dev);
 		if (private->request) {
 			spin_unlock(&sch->lock);
+			put_device(&sch->dev);
 			ret = -EBUSY;
 			continue;
 		}
-- 
2.43.0

