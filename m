Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011860;
	b=QuZSYJFViFKU6kf1+yI5w0bdBsOou8+N0faKVdB6oB9HnfDKtoKINlP9A1C1RQgEWgzl
	 vggp50xT+vFW+ToqMj/OL4R7bvPljgW0liO6TtG19bxrhy4RFSIFpXshOuCABXzI3cqtf
	 d4aYR951XkQIFe5rytQpfss5qVIVxmoKiijA9EHMRV88A2bwIHHjzPQzF8fnoXBkg/ezK
	 JJnW7VKKj9t+tyxeoIGSXqENzakdvS0f/Y3tPiFuaXySXLtEmwTjMrTvweLg16Pjwcjfo
	 P5uPJfOgMwSHgAaMCHPWLK7XYS15DXS/Yu9zPHzCMAYjyW4LcYJSfLL1CpU12lQgeUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011860;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W7CkIAwTV9BsqeNh0anBm/BT29G2nz/Kps+/cgSAWyE=;
	b=UPQ87mGAfJtbtU0edu+QIP7NbFIikq5Ma0n1j2pe4Dzm6MGtzWJ11HA8LGKgbW5Apcc+
	 TfvEq5aL3lGAO/hbs0q+C+cC8CCpbO6WjI4coKh4tKhZrn57yzT+fvobeCPL2CMza1nFu
	 JMnjQIHMUCx6piTMDCnwKHvrc+pYHLYvCC7bfgPdrsludWoOp0F8myM31L7TwRVIfinHX
	 dRfIfqzFSfsp8YiQOwV/G9Ea52aFHiRQQBIRp/Jjvr3LBnZ4jHkLJuooUYCobtuB8aI1h
	 //vzVImvOPq48BA1hDTssfcAxFEMGxwx3akZSUF5lzUfplZEA9a2NSKSW6a1gDU8/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=D9paT9fJ;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA0E606A695;
	Wed, 23 Dec 2026 07:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA0E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=D9paT9fJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011850; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=W7CkIAwTV9BsqeNh0anBm/BT29G2nz/Kps+/cgSAWyE=;
	b=D9paT9fJCE4FMqRsi447PTIa1c8jkSB6psEqkK1K047uO7P1qNrJl/HDcL+9BYLOgGCfrEdKnr+ivzqG7892ctYIcjgK8O/SFQk8WL6q/5VcFlZ9NRcN16T3Z3+H7cwDA6K5ghdAXTW94DaNl5LFk2neKPM9I8Fl2e/3JUCm4Ug=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0oY_1798011845;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0oY_1798011845 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:44:07 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
	"Oliver O'Halloran" <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>,
	Matt Evans <mattev@meta.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v3 8/9] VFIO: PCI: Retain reset slot references
Date: Wed, 23 Dec 2026 15:43:34 +0800
Message-ID: <20261223074336.1022834-9-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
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

Device-set registration and reset probing must use the same PCI slot
object throughout the VFIO device lifetime. Switch all reset probes to
the device-based helpers and retain the slot kobject returned by
pci_probe_reset_dev_slot().

Release that reference after the device set is torn down, while holding
pci_slot_mutex, and keep the PCI-specific pointer in
vfio_pci_core_device so non-PCI configurations are unaffected.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/pci.c                |  1 +
 drivers/vfio/pci/vfio_pci_core.c | 41 +++++++++++++++++++++++++-------
 include/linux/vfio_pci_core.h    |  1 +
 3 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index a32623b2f78a..5738e76d7035 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -38,6 +38,7 @@
 #include "pci.h"
 
 DEFINE_MUTEX(pci_slot_mutex);
+EXPORT_SYMBOL_GPL(pci_slot_mutex);
 
 const char *pci_power_names[] = {
 	"error", "D0", "D1", "D2", "D3hot", "D3cold", "unknown",
diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 677d44d0b892..dc2d0c6f1614 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -961,6 +961,7 @@ struct vfio_pci_walk_info {
 	int (*fn)(struct pci_dev *pdev, void *data);
 	void *data;
 	struct pci_dev *pdev;
+	struct pci_slot *slot_obj;
 	bool slot;
 	int ret;
 };
@@ -969,7 +970,8 @@ static int vfio_pci_walk_wrapper(struct pci_dev *pdev, void *data)
 {
 	struct vfio_pci_walk_info *walk = data;
 
-	if (!walk->slot || vfio_pci_dev_below_slot(pdev, walk->pdev->slot))
+	if (!walk->slot ||
+	    (walk->slot_obj && vfio_pci_dev_below_slot(pdev, walk->slot_obj)))
 		walk->ret = walk->fn(pdev, walk->data);
 
 	return walk->ret;
@@ -984,7 +986,14 @@ static int vfio_pci_for_each_slot_or_bus(struct pci_dev *pdev,
 		.fn = fn, .data = data, .pdev = pdev, .slot = slot, .ret = 0,
 	};
 
+	mutex_lock(&pci_slot_mutex);
+	walk.slot_obj = pdev->slot;
+	if (walk.slot_obj)
+		kobject_get(&walk.slot_obj->kobj);
 	pci_walk_bus(pdev->bus, vfio_pci_walk_wrapper, &walk);
+	if (walk.slot_obj)
+		kobject_put(&walk.slot_obj->kobj);
+	mutex_unlock(&pci_slot_mutex);
 
 	return walk.ret;
 }
@@ -1351,7 +1360,7 @@ static int vfio_pci_ioctl_get_pci_hot_reset_info(
 	hdr.flags = 0;
 
 	/* Can we do a slot or bus reset or neither? */
-	if (!pci_probe_reset_slot(vdev->pdev->slot))
+	if (!pci_probe_reset_dev(vdev->pdev))
 		slot = true;
 	else if (pci_probe_reset_bus(vdev->pdev->bus))
 		return -ENODEV;
@@ -1503,7 +1512,7 @@ static int vfio_pci_ioctl_pci_hot_reset(struct vfio_pci_core_device *vdev,
 		return -EINVAL;
 
 	/* Can we do a slot or bus reset or neither? */
-	if (!pci_probe_reset_slot(vdev->pdev->slot))
+	if (!pci_probe_reset_dev(vdev->pdev))
 		slot = true;
 	else if (pci_probe_reset_bus(vdev->pdev->bus))
 		return -ENODEV;
@@ -2331,6 +2340,12 @@ void vfio_pci_core_release_dev(struct vfio_device *core_vdev)
 	struct vfio_pci_core_device *vdev =
 		container_of(core_vdev, struct vfio_pci_core_device, vdev);
 
+	if (vdev->slot_kobj) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(vdev->slot_kobj);
+		vdev->slot_kobj = NULL;
+		mutex_unlock(&pci_slot_mutex);
+	}
 	vfio_pci_free_excluded_ranges(vdev);
 	mutex_destroy(&vdev->igate);
 	mutex_destroy(&vdev->ioeventfds_lock);
@@ -2343,6 +2358,7 @@ int vfio_pci_core_register_device(struct vfio_pci_core_device *vdev)
 {
 	struct pci_dev *pdev = vdev->pdev;
 	struct device *dev = &pdev->dev;
+	struct pci_slot *reset_slot = NULL;
 	int ret;
 
 	/* Drivers must set a name.  Required for sequestering SR-IOV VFs */
@@ -2380,8 +2396,10 @@ int vfio_pci_core_register_device(struct vfio_pci_core_device *vdev)
 
 	if (pci_is_root_bus(pdev->bus) || pdev->is_virtfn) {
 		ret = vfio_assign_device_set(&vdev->vdev, vdev);
-	} else if (!pci_probe_reset_slot(pdev->slot)) {
-		ret = vfio_assign_device_set(&vdev->vdev, pdev->slot);
+	} else if (!pci_probe_reset_dev_slot(pdev, &reset_slot)) {
+		ret = vfio_assign_device_set(&vdev->vdev, reset_slot);
+		if (reset_slot)
+			vdev->slot_kobj = &reset_slot->kobj;
 	} else {
 		/*
 		 * If there is no slot reset support for this device, the whole
@@ -2390,8 +2408,15 @@ int vfio_pci_core_register_device(struct vfio_pci_core_device *vdev)
 		ret = vfio_assign_device_set(&vdev->vdev, pdev->bus);
 	}
 
-	if (ret)
+	if (ret) {
+		if (reset_slot) {
+			mutex_lock(&pci_slot_mutex);
+			kobject_put(&reset_slot->kobj);
+			mutex_unlock(&pci_slot_mutex);
+			vdev->slot_kobj = NULL;
+		}
 		return ret;
+	}
 	ret = vfio_pci_vf_init(vdev);
 	if (ret)
 		return ret;
@@ -2586,12 +2611,12 @@ vfio_pci_dev_set_resettable(struct vfio_device_set *dev_set)
 				vdev.dev_set_list)->pdev;
 
 	/* pci_reset_bus() is supported */
-	if (pci_probe_reset_slot(pdev->slot) && pci_probe_reset_bus(pdev->bus))
+	if (pci_probe_reset_dev(pdev) && pci_probe_reset_bus(pdev->bus))
 		return NULL;
 
 	if (vfio_pci_for_each_slot_or_bus(pdev, vfio_pci_is_device_in_set,
 					  dev_set,
-					  !pci_probe_reset_slot(pdev->slot)))
+					  !pci_probe_reset_dev(pdev)))
 		return NULL;
 	return pdev;
 }
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index e1c5dfb8b193..4737e04cc032 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -110,6 +110,7 @@ static inline int vfio_pci_core_get_dmabuf_phys(
 struct vfio_pci_core_device {
 	struct vfio_device	vdev;
 	struct pci_dev		*pdev;
+	struct kobject		*slot_kobj;
 	const struct vfio_pci_device_ops *pci_ops;
 	void __iomem		*barmap[PCI_STD_NUM_BARS];
 	bool			bar_mmap_supported[PCI_STD_NUM_BARS];
-- 
2.47.3

