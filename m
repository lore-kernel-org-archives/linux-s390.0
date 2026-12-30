Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634810;
	b=WEHwvetH6OwsOdOZE4cWHY/SAktEYOpvgfVQ9l+F4QnzgbkVqYap/Nnjn6r3tOLfZFZo
	 MnwvRdJat5ksrgt3DOIAXI0ILoQ3FTlsflb8mMpSiWuZTuT3CMzca1orxvXuYi69pJ0hN
	 LqPfV9MKHv1FcBaZslw0gvK4xZqwNwGDGmVCz/A/IvTuiGuSMylMaNEfIqfCeHvNpmLS6
	 Tc+uOylBUnXnMH/yjVq8TSrJ+e32thOZJm+k3fhEUZyAZW4aBjkvns3BKmNzLehZ3Ak5j
	 0b9LoHSnFvh8MgHHN5886d8Jog8hJlVupTcD4jVFdcsOh27ISioXMXb5ziiUCpjc27A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634810;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uCGmzDCcI9abO+lwKdHquBhddycHl6CWFYQE4MK231o=;
	b=avC4kA9O6Pz/tTN3UWQRowSPzKi3fTRF8YHRwUa4MYoU7ruRstkWxerNvwKizaHQknQY
	 zC2sae9kyjD6hSIN+BGrWrojxOYK9cjlgqw+fDnnyixJ9QDUW9BLbkO7fuuMWNnzEYi9A
	 Js7Smo6am3pibSS3F63RYc9me4zmEksafH/sDY9zimdq5NfNFKeww/3DXl72ygFCaA7Hz
	 SKuTKt2/ptn/AMcTSEUlFvWACS/4HOQgEtZMkl5nyO2lfklgzs444QH8ClVMrXibFNT3v
	 S/0/PkyFF8ARmxSsCglXGtB1ergSxlXoagxYQ6Lxs3B2SxFFh2YSpvhJUuWXaIKJ+HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NY8JRthw;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A33606A31F;
	Wed, 30 Dec 2026 12:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NY8JRthw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uC
	GmzDCcI9abO+lwKdHquBhddycHl6CWFYQE4MK231o=; b=NY8JRthwUnhAWI4yQT
	Eq3/6m1099Ktsf4GRncFloCLkD33xG8thiUDHNjVzSLn6rp8OI69ZxOVLxTp5UXX
	Noz4zxcutw+RRsGR9ol2udX/ccXChaTyAjUnGbf6c2+arh5x9p60KRCuUhQlxDMg
	vKD/X7nJp2k69fj48uRK87eLE=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnL6n__DRrHEwnSw--.25038S4;
	Wed, 30 Dec 2026 20:46:02 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: vneethv@linux.ibm.com,
	oberpar@linux.ibm.com,
	hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	cornelia.huck@de.ibm.com,
	schwidefsky@de.ibm.com
Cc: linux-s390@vger.kernel.org,
	akpm@linux-foundation.org,
	Ma Ke <make_ruc2021@163.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] s390/cio: Fix device reference leak in chsc_async()
Date: Wed, 30 Dec 2026 20:45:50 +0800
Message-ID: <20261230124550.4105828-1-make_ruc2021@163.com>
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
X-CM-TRANSID:_____wDnL6n__DRrHEwnSw--.25038S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZryxuFy3uryrWFWfJr13Jwb_yoW8ZF1DpF
	Z5Gayqvw18ta45Ga1fJr48AFy3GrWxtasxWr1Ut3s09ryrXFyYkryFq3WY9r15urZ7XFWY
	yr13twsYga1UGaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piGjg7UUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC0wtpdGs0-Qt+QAAA3S

chsc_get_next_subchannel() calls driver_find_device(), which takes a
reference on the matched subchannel device. In chsc_async(), the
private->request branch skips the final put_device() and continues.
This leaks a device reference for every busy subchannel.

Keep the current sch reference until the next
chsc_get_next_subchannel() lookup returns.  Then drop the previous sch
with put_device(). This avoids handing a freed sch to the next lookup
if the subchannel is unregistered concurrently.

Found by code review.

Fixes: 9d92a7e1b0d0 ("[S390] cio: Add chsc subchannel driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
Changes in v2:
- Keep the current subchannel reference across 
  chsc_get_next_subchannel() and drop it after the lookup(reported by 
  Sashiko AI review).
---
 drivers/s390/cio/chsc_sch.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/s390/cio/chsc_sch.c b/drivers/s390/cio/chsc_sch.c
index 225aaac7dd30..985c3c3ef564 100644
--- a/drivers/s390/cio/chsc_sch.c
+++ b/drivers/s390/cio/chsc_sch.c
@@ -206,11 +206,19 @@ static int chsc_async(struct chsc_async_area *chsc_area,
 	int cc;
 	struct chsc_private *private;
 	struct subchannel *sch = NULL;
+	struct subchannel *next;
 	int ret = -ENODEV;
 	char dbf[10];
 
 	chsc_area->header.key = PAGE_DEFAULT_KEY >> 4;
-	while ((sch = chsc_get_next_subchannel(sch))) {
+	for (;;) {
+		next = chsc_get_next_subchannel(sch);
+		if (sch)
+			put_device(&sch->dev);
+		sch = next;
+		if (!sch)
+			break;
+
 		spin_lock(&sch->lock);
 		private = dev_get_drvdata(&sch->dev);
 		if (private->request) {
@@ -244,9 +252,10 @@ static int chsc_async(struct chsc_async_area *chsc_area,
 			 sch->schid.ssid, sch->schid.sch_no, cc);
 		if (ret == -EINPROGRESS)
 			return -EINPROGRESS;
-		put_device(&sch->dev);
-		if (ret == 0)
+		if (ret == 0) {
+			put_device(&sch->dev);
 			return 0;
+		}
 	}
 	return ret;
 }
-- 
2.43.0

