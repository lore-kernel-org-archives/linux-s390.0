Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279278;
	b=YyzXkgH9KyKL2c+54Se6beSLkR4aSfJjh30Hv7hjcTasPOOwIaZLQCdfWMBZJaoY8dOz
	 uzHGLV2fu+RZ53TRNsu1IfwEF7lhcpH6HE1En9DgCIhv1zPgwpaZbj1wgFq9fzhakV3h8
	 0rgV+srJhWxzKcOlanmKlcdBZLmzl7DRGKoViHROCYb/48hM/4segM31mAL1+XsYetiJ3
	 uBHNzzxb6cqr7beL5g/fpUJ6zkQC/pRNb6bXKI1WT4Q0dbZOEgFjxTPD6whX9akAONgCM
	 GkPpvBDmH4a2c3HCgXTy5QxBCnf8TZCaUHI5cJ1U0QsFv/mPicRsxQLyAvZLiqwx+Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wgFTp+FihYG/BN4W3eEauQi7E5PqGHoPou4fRfDMiUE=;
	b=2rQgR4VqK9gc/pHVzcMnrmvPVjI3a8eeZX5AZDDqZtWlYk9hBS6Mwu8l4ZWJPVfI+PJ2
	 3EUEMT3XZzUodGvWYRjCiP+dOZdOkN1NC499PUDPhAREiG4owo8s/BRNgJ8rB8p0pIh+1
	 +PpaAlgtNNNSK9B1fpdPjwZ6H2UnQZMzRN0jpPqdSG6gCHbNFBdjuVFK/y4Qooe5HBFEH
	 pjVBcf3Rmgksu7FiihiZupLfOGEoK9BMJ/jCivX3pbOxC9tKuVxNachn/PI3AohhNvNb5
	 B2jfztSSQhtPbucZ62ac+3Dq1PCoR+2G1e7umIq6w5LD/uIWHZOONC0j1qcitCQT3Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHz3z9gB;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3AC606A32D
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 06:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE3AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHz3z9gB
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1186c9e40so100844a12.0
        for <linux-s390@vger.kernel.org>; Wed, 02 Dec 2026 22:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279277; x=1796884077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgFTp+FihYG/BN4W3eEauQi7E5PqGHoPou4fRfDMiUE=;
        b=sHz3z9gBS2DWihtp6XgVmMYGOlH0LIHarUxWsWPrXDGHTot+GQIs53ptWVhWvnvoel
         h5gmaTsphdW6SG2nOMx39IAvdjtidqFLed3Xa6hk+9O9oZpP57J5cjK0GMpAAathnyKo
         CJXLmZpp0Q/1VTOEOjxcQFdQTScmQvBIwMnqkzzFPrD7OVcA023hN3WxZHtLyv5lfMXH
         afHEfSwwFqcfndD/1DnBBq8rOolH/TYWEL2sgNKJpB2/zQxvz4P1lSwxhCc+dtayiEJu
         IC6w2tZMQhrWD1K86gDpmfQMYAczgrpZz/U7uvf0fxscn7vvsBxqKuGsPC4X4S0lDtv0
         q0KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279277; x=1796884077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgFTp+FihYG/BN4W3eEauQi7E5PqGHoPou4fRfDMiUE=;
        b=HtUhPxrGc/Tbq80FZjLJHv4fXPdUNXOM06YfwFJswCr1JeSHgileZ3eTSSLhkcaLVp
         RIE0OkZgvESBrKUqEskQm/Mh6UepxMlHOwDDdSQ83GqLHgDfB/kgd3fGk7xCZfmwQ65j
         2ZIvFpxZ6+IERhR2NzUD2ZY/bnEzoBpTtcnHHn/GlMXhqCZ456ilrhJWFnrmTzhmMo1f
         olPuzf/DC0rddjvF7/zL+W4rgKz0i47BpbzgZDNhfuKuS150e+Kq2Alhp+lOJ8SgLt+F
         Nbkb4BTeGtPQd5y1IyktJbUrGyhd8hyR0DyydqrtU9IC/ALe9mQLZ9JjPSDkKDonQhGp
         mcuA==
X-Forwarded-Encrypted: i=1; AL+hErGWdgvqTIjgfkhstr3eQtvgksLPLBENc92SIEssoWVvmLM+H0ojD0el5VmOYqvnRTfUusIyeyY9musp@vger.kernel.org
X-Gm-Message-State: APuU4Z8tHxaycLMDqN6LGfTyH8M7nTQR7gJEfOyCBG66rYjs4dkuFBqp
	0kTF/zB8O2Q6GMRzbeZbTgOZYVhzEEg7dyGCFJE6eowZU5mHJ7yABwFXZDFt
X-Gm-Gg: AZFdTZdvEd9Lg7myLyqzkqOIMmuldgC0VjKAL84yuYlXtyGWsXYN8h83hUP+bWgeF/z
	xBIfCUNyYm2Lvq+oFzZvNOY3I0vPazVP+G86WNRcyB/I6LUP+/meiU5+QHziInPqIQqZZUJOl0w
	FQWeP/sAbW8KNmaC68B23OB/A9ZI4juyA+uKbh9/kkh20HFrcs2c79FMo1EI6O2U+RL21rXEAmd
	sgDhwh0cYhxoX+twY5DKSJrEdRnOgkCb6MhwNSHG1S3vkOEXjJpyglpOVMB72+AemHWikkKn2Lc
	/V60Fbk72g1yYffdJrEZypYUPSss3aVxvfwtPCeMk4mzF7C8JantCDHMUBtJ7kN2JZgcI85a3RA
	z+QS+qalerUVquIV2B09zGI6Vmr6XCkfRMfuqr2JYZgEyZcT3ABOmG3vyJgy9DrFq1i5i2rvjuQ
	854j83avhaayQUJymfofT8locqmSaCD35k1aHw7speujJE/A4WSYjkxsBBnFBlGRTwHucgQYyB2
	bDQwNqkiWmpVe/KAoAEMiwbv1TkFlFaQh2uUShT4bj1oZKHvDv30UarAJ1UVJfJuqcwmw51TYZE
	kFzwwz+Ywj7ZQF6qpM6dHXqkBuMdh+4GNU4zA8bfO1ah0q2QZkA+UsbqhFAJKIjEFNa3WJXrjuq
	hPyqe8Jc5MC1xzQ==
X-Received: by 2002:a17:90b:5109:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b41c95afa2mr44149109a91.38.1796279277119;
        Wed, 02 Dec 2026 22:27:57 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm22450002a12.24.2026.12.02.22.27.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 22:27:56 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] s390/zcrypt: Put the opened zcdn device in zcrypt_release()
Date: Thu,  3 Dec 2026 14:27:50 +0800
Message-ID: <20261203032056.db46df7057fc.zcrypt-zcdn@gmail.com>
X-Mailer: git-send-email 2.50.1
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

zcrypt_open() keeps the device reference returned by
find_zcdndev_by_devt() and stores a pointer to that device's permissions
in filp->private_data. zcrypt_release() instead looks the device up
again by its devt and drops two references on the result.

If the original zcdn device is destroyed while the file is open, the
lookup can find no device or a new device using the same minor. The
original reference then leaks. In the latter case the replacement
device also loses a reference it never handed out, which can cause
use-after-free when it is subsequently destroyed.

Recover the originally opened device from filp->private_data and put
only that device. The global ap_perms pointer identifies files for
which zcrypt_open() took no zcdn reference.

Fixes: 00fab2350e6b ("s390/zcrypt: multiple zcrypt device nodes support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on s390 fixes as merged in next-20261201.
Compile-tested on next-20261104: s390x, GCC 14.2.0, W=1,
CONFIG_AP=y and CONFIG_ZCRYPT=m.
Baseline and patched objects built without warnings.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/s390/crypto/zcrypt_api.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/s390/crypto/zcrypt_api.c b/drivers/s390/crypto/zcrypt_api.c
index 80435fd8e6ad6107a4d47a811b223b35eed5a160..ae3b4b4babec8eaf8e996ccdc3c1babae3074d9f 100644
--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -528,17 +528,14 @@ static int zcrypt_open(struct inode *inode, struct file *filp)
  */
 static int zcrypt_release(struct inode *inode, struct file *filp)
 {
-	if (filp->f_inode->i_cdev == &zcrypt_cdev) {
-		struct zcdn_device *zcdndev;
+	struct ap_perms *perms = filp->private_data;
 
-		mutex_lock(&ap_attr_mutex);
-		zcdndev = find_zcdndev_by_devt(filp->f_inode->i_rdev);
-		mutex_unlock(&ap_attr_mutex);
-		if (zcdndev) {
-			/* 2 puts here: one for find, one for open */
-			put_device(&zcdndev->device);
-			put_device(&zcdndev->device);
-		}
+	/* put the reference zcrypt_open() took on this zcdn device */
+	if (perms != &ap_perms) {
+		struct zcdn_device *zcdndev =
+			container_of(perms, struct zcdn_device, perms);
+
+		put_device(&zcdndev->device);
 	}
 
 	atomic_dec(&zcrypt_open_count);

base-commit: a07bc01bec2337151166442b15047b8861c4b23e
